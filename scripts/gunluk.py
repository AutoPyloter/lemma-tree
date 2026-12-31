#!/usr/bin/env python3
"""
Günlük keşif: her gün tarihe bağlı rastgele bir işlem kümesiyle keşif motorunu
çalıştırır, adayları Lean'de kanıtlamaya çalışır, kanıtlananları Mathlib'e karşı
tarar ve sonucu adaylar/<TARİH>/ klasörüne yazar.

  python scripts/gunluk.py                 # bugünün keşfi
  python scripts/gunluk.py --tarih 2026-12-10 --en-fazla 12 --tarama 6
  python scripts/gunluk.py --lean-yok      # Lean olmadan sadece adayları üret

GitHub Actions bunu her gün çalıştırır ve sonucu Pull Request olarak açar
(.github/workflows/gunluk.yml). Adaylar kütüphaneye OTOMATİK GİRMEZ: bir insan
gözden geçirip `python scripts/lt.py terfi ...` ile taşır.
"""
import argparse
import datetime as dt
import glob
import json
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "kesif"))
import lt  # noqa: E402
import kesif  # noqa: E402

POOL = ["+", "-", "max", "min", "*", "gcd", "lcm", "%", "phi", "minfac", "pi"]


def norm(s):
    return " ".join(s.replace("(", " ( ").replace(")", " ) ").split())


def seen_statements():
    seen = set()
    for it in lt.load_all():
        if it["public"]:
            st = lt.statement_of(it["src"], it["public"][0])
            if st and ":" in st:
                seen.add(norm(st.split(":", 1)[1].split(":", 1)[-1]))
    for p in glob.glob(os.path.join(lt.ROOT, "adaylar", "*", "adaylar.json")):
        for c in json.load(open(p, encoding="utf-8")).get("adaylar", []):
            seen.add(norm(c["lean"]))
    return seen


def short(tac):
    if tac.startswith("(simp [Nat.gcd"):
        return "gcd simp"
    if tac.startswith("(rcases"):
        return "durum ayrımı"
    if tac.startswith("(simp only") and "gcd" in tac:
        return "EBOB şablonu"
    if tac.startswith("(simp only"):
        return "min/max açılımı"
    return tac


AC_OPS = {"+", "*", "max", "min", "Nat.gcd", "Nat.lcm"}


def _oturum_sirasi(path):
    key = os.path.basename(os.path.dirname(path))
    m = re.match(r"(\d{4}-\d{2}-\d{2})(?:-(.*))?$", key)
    tarih, ek = (m.group(1), m.group(2) or "") if m else (key, "")
    sayi = int(ek) if ek.isdigit() else (int(re.sub(r"\D", "", ek) or 0) if ek else 0)
    return (tarih, sayi, ek)


def op_verimi(son=20):
    """Son `son` keşif oturumundan her işlemin verimi (UCB1): ortalama verim (en iyiye göre ölçekli) +
    az denenen işlemler için keşif bonusu. Verim = oturumdaki içerik taşıyan, Lean'de kanıtlanmış ve Mathlib'de
    bulunmayan aday sayısı."""
    import glob
    import math
    import sadelik
    files = sorted(glob.glob(os.path.join(lt.ROOT, "adaylar", "*", "adaylar.json")), key=_oturum_sirasi)
    runs = {o: 0 for o in POOL}
    good = {o: 0 for o in POOL}
    used = 0
    for p in reversed(files):
        if used >= son:
            break
        try:
            d = json.load(open(p, encoding="utf-8"))
        except Exception:
            continue
        ops = (d.get("motor") or {}).get("ops") or []
        if not ops:
            continue
        used += 1
        g = 0
        for c in d.get("adaylar", []):
            m = str(c.get("mathlib", ""))
            if not c.get("lean_kanit") or m.startswith("var") or " = " not in c["lean"]:
                continue
            try:
                if sadelik.icerik_yok(*c["lean"].split(" = ", 1)):
                    continue
            except Exception:
                pass
            g += 1
        for o in ops:
            if o in runs:
                runs[o] += 1
                good[o] += g
    mean = {o: good[o] / runs[o] if runs[o] else 0.0 for o in POOL}
    top = max(mean.values()) or 1.0
    total = sum(runs.values()) + 1
    score = {o: mean[o] / top + math.sqrt(2 * math.log(total) / (runs[o] + 1)) for o in POOL}
    return score, runs, good


def verime_gore(rng, k):
    """İşlemleri verimleriyle orantılı, yerine koymadan seç."""
    w, runs, good = op_verimi()
    print("  işlem verimi: " + ", ".join(f"{o} {w[o]:.2f} ({good[o]}/{runs[o]})"
                                         for o in sorted(w, key=lambda o: -w[o])))
    pool, out = list(POOL), []
    for _ in range(k):
        tot = sum(w[o] for o in pool)
        r, acc = rng.random() * tot, 0.0
        for o in pool:
            acc += w[o]
            if acc >= r:
                out.append(o); pool.remove(o); break
    return out


def only_ac(lean):
    """Yalnızca TEK bir değişmeli-birleşmeli işlemden oluşan yasalar (ör. x + (y + z) = y + (x + z))
    değişme/birleşme kurallarının sıradan örnekleridir; günlük seçime alınmaz."""
    import re
    ops = set(re.findall(r"Nat\.gcd|max|min|[+*\-]", lean))
    return len(ops) == 1 and ops <= AC_OPS


def atomic_side(lean):
    """Bir tarafı tek değişken ya da sabit olan yasalar (ör. 0 = x - max x y) çoğunlukla
    yutma yasalarının sıradan örnekleridir; günlük seçime alınmaz."""
    l, r = (t.strip() for t in lean.split("=", 1))
    return any(t.isdigit() or t.isidentifier() for t in (l, r))


def order_absorption(lean):
    """`A = max A B`, `A = min B A` biçimindeki yasalar (bir yan, öbür yanın en dıştaki max/min
    işleminin doğrudan argümanı) yalnızca `B ≤ A` / `A ≤ B` eşitsizliğinin kılığıdır
    (ör. `x * y = max (min x y) (x * y)`); `A = A % B` de öyledir. Günlük seçime alınmaz. gcd/lcm yutmaları
    (bölünebilirlik bilgisi taşıdıkları için) bu filtreye girmez."""
    if " = " not in lean:
        return False
    l, r = (kesif.parse_lean(t.strip()) for t in lean.split(" = ", 1))
    if l is None or r is None:
        return False
    # `A - (A - B)` = `min A B` (kesik çıkarmada koşulsuz): `π x = x - (x - π x)` da bir yutmadır
    l, r = _tsub_min(l), _tsub_min(r)
    for a, b in ((l, r), (r, l)):
        if b[0] in ("max", "min") and len(b) == 3 and a in (b[1], b[2]):
            return True
        # `A = A % B` yalnızca `A < B ∨ B = 0` demektir (ör. `π x = π x % x`): eşitsizlik kılığı.
        # (`A = A - B` bilerek dışarıda: LT-0089 bu biçimde terfi edilmişti.)
        if b[0] == "%" and len(b) == 3 and a == b[1]:
            return True
    return False


def _tsub_min(t):
    """Terimdeki her `A - (A - B)` alt terimini `min A B` ile değiştirir (Nat'ta her zaman eşittir)."""
    if not isinstance(t, tuple) or t[0] in ("v", "c"):
        return t
    t = (t[0],) + tuple(_tsub_min(c) for c in t[1:])
    if t[0] == "-" and isinstance(t[2], tuple) and t[2][0] == "-" and t[2][1] == t[1]:
        return ("min", t[1], t[2][2])
    return t


def _degiskensiz(t):
    return t[0] == "c" if t[0] in ("v", "c") else all(_degiskensiz(c) for c in t[1:])


def _sabit_deger(t):
    """Değişkensiz bir terimin değeri (Lean'in Nat anlamıyla)."""
    import math
    if t[0] == "c":
        return t[1]
    a = _sabit_deger(t[1])
    if t[0] == "phi":
        return sum(1 for k in range(1, a + 1) if math.gcd(a, k) == 1)
    if t[0] == "minfac":
        return 2 if a == 0 else next(d for d in range(2, a + 1) if a % d == 0) if a > 1 else 1
    if t[0] == "pi":
        return sum(1 for n in range(2, a + 1) if all(n % d for d in range(2, int(n ** 0.5) + 1)))
    b = _sabit_deger(t[2])
    return {"+": a + b, "-": max(a - b, 0), "*": a * b, "%": a % b if b else a,
            "max": max(a, b), "min": min(a, b), "gcd": math.gcd(a, b),
            "lcm": a * b // math.gcd(a, b) if a and b else 0}[t[0]]


def _kapali_yerine(t, bulunan):
    """Değişkensiz birli işlem alt terimlerini (`Nat.minFac 0` gibi) değerleriyle değiştirir."""
    if t[0] in ("v", "c"):
        return t
    if t[0] in ("phi", "minfac", "pi") and _degiskensiz(t[1]):
        d = _sabit_deger(t)
        bulunan.append(d)
        return ("c", d)
    return (t[0],) + tuple(_kapali_yerine(c, bulunan) for c in t[1:])


def kapali_sabit(lean, sabitler=(0, 1)):
    """`Nat.minFac 0`, `Nat.totient 1` gibi değişkensiz birli işlem alt terimleri yalnızca bir sabitin
    kılığıdır. Değeri zaten aranan sabitlerden biriyse (φ 1 = 1, π 1 = 0) aynı yasanın daha kısa hâli
    arama uzayındadır; değilse (minFac 0 = 2) ve sabit yerine konunca yasa bilinen bir sınıfa düşüyorsa
    (`(x - y) - y = x - (y * Nat.minFac 0)` → `x - y - y = x - y * 2`, omega) yeni bilgi taşımaz.
    Her iki durumda da günlük seçime alınmaz."""
    if " = " not in lean:
        return False
    import sadelik
    yanlar, bulunan = [], []
    for yan in lean.split(" = ", 1):
        t = kesif.parse_lean(yan.strip())
        if t is None:
            return False
        yanlar.append(_kapali_yerine(t, bulunan))
    if not bulunan:
        return False
    return any(d in sabitler for d in bulunan) or sadelik.bilinen_sinif(*yanlar)


def _birli_rastgele(op, a, rng, bellek):
    """Birli işlemin yalnızca temel sınırlarını sağlayan rastgele bir "sahte" değeri (aynı girdiye aynı
    değer). phi: φ 0 = 0, 1 ≤ φ t ≤ t; minfac: minFac 0 = 2, minFac 1 = 1, 2 ≤ minFac t ≤ t;
    pi: π 0 = π 1 = 0, 1 ≤ π t ≤ t - 1."""
    k = (op, a)
    if k not in bellek:
        if op == "phi":
            bellek[k] = 0 if a == 0 else rng.randint(1, a)
        elif op == "minfac":
            bellek[k] = 2 if a == 0 else 1 if a == 1 else rng.randint(2, a)
        else:
            bellek[k] = 0 if a < 2 else rng.randint(1, a - 1)
    return bellek[k]


def _degerle(t, env, rng, bellek):
    import math
    if t[0] == "c":
        return t[1]
    if t[0] == "v":
        return env[t[1]]
    a = _degerle(t[1], env, rng, bellek)
    if t[0] in ("phi", "minfac", "pi"):
        return _birli_rastgele(t[0], a, rng, bellek)
    b = _degerle(t[2], env, rng, bellek)
    return {"+": a + b, "-": max(a - b, 0), "*": a * b, "%": a % b if b else a,
            "max": max(a, b), "min": min(a, b), "gcd": math.gcd(a, b),
            "lcm": a * b // math.gcd(a, b) if a and b else 0}[t[0]]


def _degiskenler(t, out):
    if t[0] == "v":
        out.add(t[1])
    elif t[0] != "c":
        for c in t[1:]:
            _degiskenler(c, out)
    return out


def _birli_var(t):
    return t[0] in ("phi", "minfac", "pi") or (t[0] not in ("v", "c") and any(_birli_var(c) for c in t[1:]))


def birli_sinir(lean, deneme=40, nokta=150):
    """φ, minFac, π içeren bir yasa, bu işlemler yerine YALNIZCA temel sınırlarını (φ t ≤ t, 1 ≤ minFac t
    ≤ t, …) sağlayan rastgele fonksiyonlar konduğunda da tutuyorsa, işlem hakkında o sınırlardan başka
    bir şey söylemiyordur (ör. `x - y = max x (Nat.totient y) - y`, `x + (y - Nat.totient y) =
    (x + y) - Nat.totient y`, `Nat.minFac x = 1 + (Nat.minFac x - 1)`): eşitsizlik kılığı. Günlük seçime
    alınmaz. Bölünebilirlik (`x % Nat.minFac x`), çarpımsallık ya da asallık kullanan yasalar rastgele
    fonksiyonla bozulduğu için bu filtreye takılmaz."""
    if " = " not in lean:
        return False
    yanlar = [kesif.parse_lean(t.strip()) for t in lean.split(" = ", 1)]
    if None in yanlar or not any(_birli_var(t) for t in yanlar):
        return False
    vs = sorted(_degiskenler(yanlar[0], set()) | _degiskenler(yanlar[1], set()))
    rng = random.Random(lean)
    for _ in range(deneme):
        bellek = {}
        for _ in range(nokta):
            env = {v: rng.randint(0, 12) for v in vs}
            if _degerle(yanlar[0], env, rng, bellek) != _degerle(yanlar[1], env, rng, bellek):
                return False
    return True


def _ayni(a, b):
    import sadelik
    return sadelik.norm(a) == sadelik.norm(b)


def _carpanlar(t, out):
    """Çarpım ağacını düzleştirir: `(a * b) * c` → [a, b, c]."""
    if t[0] == "*":
        _carpanlar(t[1], out)
        _carpanlar(t[2], out)
    else:
        out.append(t)
    return out


def _sifir_olabilir(t):
    """Örnek noktalardan birinde 0 değerini alıyorsa True (bu, sıfır olabildiğinin kesin tanığıdır)."""
    import sadelik
    try:
        return bool((kesif.eval_tree(t, sadelik._env()) == 0).any())
    except Exception:
        return False


def _sifir_bir(t):
    """Biçimi gereği yalnızca 0 ya da 1 olabilen terimler: `1 - t`, `min t 1`, `min 1 t`."""
    if t[0] == "-" and t[1] == ("c", 1):
        return True
    return t[0] == "min" and ("c", 1) in (t[1], t[2])


def kosul_kiligi(lean):
    """İki biçim, eşitliğin aslında koşullu bir gerçeğin (bir eşitsizlik ya da 0/1 uç durumu) kılığı olduğunu
    gösterir; günlük seçime alınmaz:
    - İki yan da çarpım ve (çarpanlar düzleştirilince) ortak bir kesik çıkarma çarpanı `C = b - a` var, `C` de
      sıfır olabiliyor: yasa yalnızca `a < b → …` der (ör. `x * (y - x) = (x % y) * (y - x)`: `x < y → x % y = x`).
      `C` hiç sıfır olmuyorsa (`(x + 1) - x`) yasa koşulsuzdur, filtreye girmez.
    - `A = A - B`, `B` biçimi gereği yalnızca 0/1 (`1 - x`, `min x 1`): yasa yalnızca `B = 1 → A = 0` der
      (ör. `x * y = (x * y) - (1 - x)`: `x = 0`'daki uç durum). LT-0089 `x - y = (x - y) - (y - x)` gibi
      `B`'si başka değerler alan yasalar bu filtreye girmez.
    - `A = A * B`, `A = B * A` ya da `A = lcm A B` (her iki sırayla), `B` yine yalnızca 0/1: `B = 1`'de iki yan
      özdeş, `B = 0`'da yasa yalnızca `A = 0` der (ör. `x - y = (x - y) * min x 1`: `x = 0 → x - y = 0`;
      `x + x = lcm (x + x) (min x 1)`)."""
    if " = " not in lean:
        return False
    yanlar = [kesif.parse_lean(t.strip()) for t in lean.split(" = ", 1)]
    if None in yanlar:
        return False
    l, r = yanlar
    if l[0] == "*" and r[0] == "*":
        sag = _carpanlar(r, [])
        for c in _carpanlar(l, []):
            if c[0] == "-" and any(_ayni(c, d) for d in sag) and _sifir_olabilir(c):
                return True
    for a, b in ((l, r), (r, l)):
        if b[0] == "-" and _ayni(a, b[1]) and _sifir_bir(b[2]):
            return True
        if _sifir_bir_carpan(a, b):
            return True
    return False


def _sifir_bir_carpan(a, b):
    """`b` = `a * B`, `B * a`, `lcm a B` ya da `lcm B a` ve `B` yalnızca 0/1 ise True."""
    if b[0] not in ("*", "lcm") or len(b) != 3:
        return False
    return any(_ayni(a, p) and _sifir_bir(q) for p, q in ((b[1], b[2]), (b[2], b[1])))


def known_laws():
    """Motor v2 için bilinen eşitlikler: kütüphane lemmaları + daha önce Lean'in kanıtladığı adaylar."""
    out = []
    for it in lt.load_all():
        if not it["public"]:
            continue
        st = lt.statement_of(it["src"], it["public"][0])
        if not st:
            continue
        body = st.rsplit(") :", 1)[-1] if ") :" in st else st
        if body.count("=") == 1 and not any(t in body for t in ("≤", "↔", "<", "≠")):
            l, r = body.split("=")
            out.append((l.strip(), r.strip()))
    for p in glob.glob(os.path.join(lt.ROOT, "adaylar", "*", "adaylar.json")):
        for c in json.load(open(p, encoding="utf-8")).get("adaylar", []):
            if c.get("lean_kanit") and c["lean"].count("=") == 1:
                l, r = c["lean"].split("=")
                out.append((l.strip(), r.strip()))
    return out


def _icinde(klasor, ad):
    """klasor/ad; dosya bir bağlantıyla klasörün dışını gösteriyorsa durur."""
    return kesif.guvenli_yol(os.path.join(klasor, ad), klasor)


def write_reports(key, ops, consts, stats, npicked, cands, out_dir):
    """adaylar/<key>/README.md ve docs/GUNLUK.md satırını üretir (JSON'dan yeniden de çağrılabilir)."""
    good = [c for c in cands if c["lean_kanit"] and c["mathlib"] == "yok"]
    nproved = sum(1 for c in cands if c["lean_kanit"])
    md = [f"# Günlük keşif · {key}", "",
          f"İşlemler: `{' '.join(ops)}` · sabitler: `{consts}` · boyut ≤ {stats.get('boyut', 7)} · "
          f"{stats['terim']} terim → {stats['ham_cift']} ham eşit çift → **{stats['yasa']} yasa** "
          f"→ {npicked} yeni aday"
          + (f" (ağaç yenilik testi {stats['agacta_var']} adayı eledi)" if stats.get("agacta_var") else ""), "",
          f"🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): {len(good)}**", "",
          "| No | Özdeşlik | Lean | Mathlib |", "|---|---|---|---|"]
    for c in cands:
        md.append(f"| {c['no']} | `{c['metin']}` | {('✅ ' + short(c['lean_kanit'])) if c['lean_kanit'] else '❌'} "
                  f"| {c['mathlib']} |")
    md += ["", "Bir adayı kütüphaneye almak için:", "", "```bash",
           f"python scripts/lt.py terfi {key} <no> --alan Nat/... --ad <lean_adi> "
           "--baslik \"...\" --yazar \"Ad Soyad\" --github kullanici", "```", ""]
    with open(_icinde(out_dir, "README.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(md))

    log = os.path.join(lt.ROOT, "docs", "GUNLUK.md")
    line = (f"| {key} | `{' '.join(ops)}` {consts} | {stats['yasa']} | {npicked} | "
            f"{nproved} | {len(good)} | [adaylar](../adaylar/{key}/README.md) |")
    txt = open(log, encoding="utf-8").read() if os.path.exists(log) else ""
    if f"| {key} |" not in txt:
        with open(log, "a", encoding="utf-8") as f:
            f.write(line + "\n")
    print(f"  yazıldı: adaylar/{key}/  (terfiye hazır: {len(good)})")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tarih", default=dt.date.today().isoformat())
    ap.add_argument("--en-fazla", type=int, default=12, help="Lean'e gönderilecek aday sayısı")
    ap.add_argument("--tarama", type=int, default=6, help="Mathlib'de aranacak en fazla aday")
    ap.add_argument("--lean-yok", action="store_true")
    ap.add_argument("--oturum", help="aynı gün ek keşif oturumu adı (ör. b, gece2); klasör TARİH-OTURUM")
    ap.add_argument("--ops", nargs="+", choices=POOL, help="işlemleri elle seç (varsayılan: tarihe bağlı rastgele)")
    ap.add_argument("--sabitler", nargs="+", type=int)
    ap.add_argument("--boyut", type=int, help="terim boyutu (varsayılan 7; derin çalıştırmalarda 9)")
    ap.add_argument("--rapor", metavar="KEY", help="adaylar/KEY/adaylar.json'dan raporları yeniden üret")
    a = ap.parse_args()
    adaylar_dir = kesif.guvenli_yol(os.path.join(lt.ROOT, "adaylar"), lt.ROOT)

    if a.rapor:
        rapor_dir = kesif.guvenli_yol(os.path.join(adaylar_dir, kesif.guvenli_ad(a.rapor)), adaylar_dir)
        with open(_icinde(rapor_dir, "adaylar.json"), encoding="utf-8") as f:
            d = json.load(f)
        st = d["motor"]
        write_reports(a.rapor, st["ops"], st["sabitler"], st, len(d["adaylar"]), d["adaylar"], rapor_dir)
        return

    try:
        if not re.match(r"^\d{4}-\d{2}-\d{2}$", a.tarih):
            raise ValueError
        dt.date.fromisoformat(a.tarih)          # gerçek bir takvim günü olmalı
    except ValueError:
        raise SystemExit(f"Geçersiz tarih (YYYY-AA-GG bekleniyor): {a.tarih!r}")
    if a.oturum and (len(a.oturum) > 60 or kesif.guvenli_ad(a.oturum) is None):
        raise SystemExit(f"Geçersiz oturum adı (en çok 60 karakter): {a.oturum!r}")

    key = a.tarih + (f"-{a.oturum}" if a.oturum else "")
    # Var olan bir günün kaydının üzerine asla yazma: otomatik ek oturum adı ver
    n = 2
    while os.path.exists(os.path.join(lt.ROOT, "adaylar", key, "adaylar.json")):
        key = f"{a.tarih}-{a.oturum + '-' if a.oturum else ''}{n}"
        n += 1
    kesif.guvenli_ad(key)                        # keşif başlamadan önce anahtarı doğrula
    # İşlem kümesi son anahtardan seçilir: aynı gün içindeki her çalıştırma farklı işlemler dener
    rng = random.Random(key)
    # Çoğu çalıştırma 3-4 işlem / boyut 7; dörtte biri 2 işlemle daha derin (boyut 9) arar
    derin = a.ops is None and rng.random() < 0.25
    k = 2 if derin else rng.choice([3, 3, 4])
    secim = "elle"
    if a.ops:
        ops = sorted(a.ops, key=POOL.index)
    elif rng.random() < 0.3:
        ops, secim = sorted(rng.sample(POOL, k), key=POOL.index), "rastgele"
    else:
        ops, secim = sorted(verime_gore(rng, k), key=POOL.index), "verim"
    print(f"  işlem seçimi: {secim}")
    consts = a.sabitler or ([0] if derin else [0, 1] if (len(ops) == 3 and rng.random() < 0.5) else [0])
    boyut = a.boyut or (9 if derin else 7)
    seed = int(a.tarih.replace("-", "")) + sum(map(ord, key))
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a") as f:
            f.write(f"key={key}\n")
    print(f"[{key}] işlemler: {ops} sabitler: {consts}")
    known = known_laws()
    stats, laws = kesif.run(ops, consts, boyut, seed=seed, quiet=True, known=known)
    print(f"  motor v2: {stats['yasa']} yeni yasa ({stats['terim']} terim, {stats['ham_cift']} ham çift, "
          f"{stats['bilinen_yasa']}/{len(known)} bilinen yasa budamaya katıldı)")

    seen = seen_statements()
    fresh = [e for e in laws if e["boyut"] >= 8 and norm(e["lean"]) not in seen
             and not only_ac(e["lean"]) and not atomic_side(e["lean"])
             and not order_absorption(e["lean"]) and not kapali_sabit(e["lean"], tuple(consts))
             and not birli_sinir(e["lean"]) and not kosul_kiligi(e["lean"])]
    # İçerik taşımayanları Lean'e hiç gönderme: 0/1 uç durumu, aynı ifadeye inen, keyfi özel durum
    import sadelik
    n0 = len(fresh)
    fresh = [e for e in fresh if " = " in e["lean"] and not sadelik.icerik_yok(*e["lean"].split(" = ", 1))
             and not sadelik.bilinen_sinif(*e["lean"].split(" = ", 1))]
    if n0 - len(fresh):
        print(f"  içerik taşımadığı için Lean'e gönderilmeyen: {n0 - len(fresh)}")
    # Ağaç yenilik testi: bilinen bir yasanın örneği / bir adımı, atomlu halka-doğrusal özdeşlik ya da
    # max t 1 korumalı tekrar olanlar Lean'e gönderilmez (scripts/agac_yenilik.py)
    import agac_yenilik
    dz = agac_yenilik.dizin()
    gerekce = {id(e): agac_yenilik.neden(*e["lean"].split(" = ", 1), dz) for e in fresh}
    eski = [e for e in fresh if gerekce[id(e)]]
    fresh = [e for e in fresh if not gerekce[id(e)]]
    stats["agacta_var"] = len(eski)
    if eski:
        print(f"  ağaçta zaten olduğu için Lean'e gönderilmeyen: {len(eski)}")
        for e in eski[:10]:
            print(f"    {e['lean']}  ←  {gerekce[id(e)]}")
    # İkinci, çok daha geniş sayısal test: 300 girdide tesadüfen tutan yanlış adayları ele
    reddedilen = [e for e in fresh if kesif.heavy_check(e["lean"]) is False]
    fresh = [e for e in fresh if e not in reddedilen]
    if reddedilen:
        print(f"  geniş sayısal testte elenen (yanlış) aday: {len(reddedilen)}")
    picked = sorted(fresh, key=lambda e: -e["boyut"])[: a.en_fazla]
    print(f"  yeni ve yeterince büyük: {len(fresh)} → seçilen: {len(picked)}")

    stmts = [f"{kesif.binders(e['degiskenler'])}: {e['lean']}" for e in picked]
    proved, found = {}, {}
    if not a.lean_yok and picked:
        import leanutil
        # v2 + v3 taktiklerine v4'ün EBOB/mod paketi eklenir: ilk varsayım turunda (16 Aralık) 30 kanıtın 18'ini verdi
        tactics = (list(leanutil.DEFAULT_TACTICS) + leanutil.v3_tactics(stmts)
                   + [f for f in leanutil.v4_tactics(stmts) if f.__name__ == "ebob"])
        proved = leanutil.prove_each(
            stmts, tactics=tactics,
            extra=lambda i: leanutil.case_bash(picked[i]["degiskenler"],
                                                      gcd="gcd" in picked[i]["lean"]))
        order = [i for i in range(len(picked)) if i in proved][: a.tarama]
        res = leanutil.mathlib_search([stmts[i] for i in order])
        found = dict(zip(order, res))
        print(f"  Lean kanıtladı: {len(proved)}/{len(picked)}; Mathlib taraması: {len(order)}")

    out_dir = kesif.guvenli_yol(os.path.join(adaylar_dir, kesif.guvenli_ad(key)), adaylar_dir)
    os.makedirs(out_dir, exist_ok=True)
    cands = []
    for i, e in enumerate(picked):
        if i in found:
            m = "yok" if found[i] is None else ("?" if found[i] == "?" else f"var: {found[i]}")
        else:
            m = "taranmadı"
        cands.append({"no": i + 1, "metin": e["metin"], "lean": e["lean"],
                      "degiskenler": e["degiskenler"], "boyut": e["boyut"],
                      "lean_kanit": proved.get(i), "mathlib": m, "sayisal": "100k-gecti"})

    lean = ["import Mathlib", "",
            "-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.",
            f"-- Terfi: python scripts/lt.py terfi {key} <no> --alan ... --ad ...", ""]
    where = {}
    for c in cands:
        if c["lean_kanit"]:
            b = kesif.binders(c["degiskenler"])
            lean.append(f"theorem aday_{c['no']} {b}: {c['lean']} := by {c['lean_kanit']}")
            where[len(lean)] = c          # satır numarası (1'den)
    text = "\n".join(lean) + "\n"
    if where and not a.lean_yok:
        # Son güvenlik: dosyanın tamamını bir kez daha derle; hata veren adayı "kanıtsız" say
        import leanutil
        path, out = leanutil.run_lean("AdaylarSon", text)
        for ln in leanutil.error_lines(out, path):
            if ln in where:
                where[ln]["lean_kanit"] = None
                where[ln]["mathlib"] = "taranmadı"
        lean = [l for i, l in enumerate(lean, 1) if i not in where or where[i]["lean_kanit"]]
        text = "\n".join(lean) + "\n"
    with open(_icinde(out_dir, "Adaylar.lean"), "w", encoding="utf-8") as f:
        f.write(text)
    with open(_icinde(out_dir, "adaylar.json"), "w", encoding="utf-8") as f:
        json.dump({"tarih": a.tarih, "motor": stats, "adaylar": cands}, f,
                  ensure_ascii=False, indent=1)

    write_reports(key, ops, consts, stats, len(picked), cands, out_dir)


if __name__ == "__main__":
    main()
