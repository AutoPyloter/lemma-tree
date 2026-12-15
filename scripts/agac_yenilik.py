#!/usr/bin/env python3
"""
Ağaç yenilik testi: bir aday eşitlik ağaçta ya da bilinen bir karar yönteminde ZATEN VAR mı?

Mathlib taraması (`scripts/yenilik.py`, `exact?`) yalnızca Lean'in kanıtladığı adaylara ve
tek bir Mathlib lemmasına bakar. Bu test ise adayları Lean'e göndermeden ÖNCE, ağacın kendisine
karşı eler. Bir aday şu dört durumdan birindeyse yeni değildir:

  1. örnek      : bilinen bir yasanın değişken yerine koyulmuş hâli (değişmelilik ve yön farkı dahil).
                  Örn. LT-0233 `minFac (x * minFac y) = minFac (lcm x y)` varken
                  `minFac (x * minFac (y + z)) = minFac (lcm x (y + z))`.
  2. bir-adım   : iki yan, bilinen bir yasanın bir örneğini BİR alt terimde uygulayınca birbirine dönüşüyor
                  (bağlam içinde tek yeniden yazma). Örn. `gcd x y` bilinen bir yasayla `gcd y x`'e
                  döndüğü için `z + gcd x y = z + gcd y x`.
  3. atomlu-sınıf: φ x, gcd x y gibi alt terimler serbest değişken (atom) sayıldığında eşitlik bir halka
                  ya da doğrusal (omega) özdeşliğine dönüşüyor. Örn. `φ x * (y + y) = y * (φ x + φ x)`.
  4. sınır-koruması: `max t 1` korumaları t ile değiştirilince eşitlik boşalıyor ya da 1-3'e düşüyor;
                  aday yalnızca t = 0 sınırını söylüyor. Örn. `max x 1 = gcd x (max x 1)` → `x = gcd x x`.

"Bilinen yasa" = kütüphanedeki lemmalar (docs/katalog.json) + daha önce Lean'in kanıtladığı keşif adayları
(adaylar/*/adaylar.json). Eşleme sözdizimseldir (birleşmelilik dikkate alınmaz); bu bir kanıt değil,
bir eleme ölçütüdür.

  python3 scripts/agac_yenilik.py "Nat.gcd x (y * z) = Nat.gcd x (z * y)"
  python3 scripts/agac_yenilik.py --gecmis       # geçmiş adayları geriye dönük tara (özet)
"""
import argparse
import glob
import json
import os
import re
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "kesif"))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
from kesif import eval_tree, parse_lean, UNARY_OPS  # noqa: E402

COMM = {"+", "*", "max", "min", "gcd", "lcm"}


# ---------------------------------------------------------------- terim yardımcıları

def _t(x):
    return parse_lean(x) if isinstance(x, str) else x


def show(t):
    if t[0] == "v": return t[1]
    if t[0] == "c": return str(t[1])
    if t[0] in UNARY_OPS: return f"{t[0]}({show(t[1])})"
    return f"({t[0]} {show(t[1])} {show(t[2])})"


def norm(t):
    """Değişmeli işlemlerin argümanlarını sıralar."""
    if t[0] in ("v", "c"):
        return t
    if t[0] in UNARY_OPS:
        a = norm(t[1]); return (t[0], a, a)
    a, b = norm(t[1]), norm(t[2])
    if t[0] in COMM and show(b) < show(a):
        a, b = b, a
    return (t[0], a, b)


def tvars(t, acc=None):
    acc = set() if acc is None else acc
    if t[0] == "v":
        acc.add(t[1])
    elif t[0] != "c":
        tvars(t[1], acc)
        if t[0] not in UNARY_OPS:
            tvars(t[2], acc)
    return acc


def size(t):
    if t[0] in ("v", "c"): return 1
    if t[0] in UNARY_OPS: return 1 + size(t[1])
    return 1 + size(t[1]) + size(t[2])


def subst(t, m):
    if t[0] == "v": return m.get(t[1], t)
    if t[0] == "c": return t
    if t[0] in UNARY_OPS:
        a = subst(t[1], m); return (t[0], a, a)
    return (t[0], subst(t[1], m), subst(t[2], m))


def positions(t, path=()):
    yield path, t
    if t[0] in ("v", "c"):
        return
    yield from positions(t[1], path + (1,))
    if t[0] not in UNARY_OPS:
        yield from positions(t[2], path + (2,))


def replace(t, path, new):
    if not path: return new
    if t[0] in UNARY_OPS:
        a = replace(t[1], path[1:], new); return (t[0], a, a)
    lst = list(t); lst[path[0]] = replace(t[path[0]], path[1:], new)
    return tuple(lst)


def match(p, t, m):
    """Desen p'yi terim t'ye eşleyen tüm yerine koymalar (değişmeli işlemlerde iki sıra da denenir)."""
    if p[0] == "v":
        if p[1] in m:
            if norm(m[p[1]]) == norm(t):
                yield m
            return
        m2 = dict(m); m2[p[1]] = t
        yield m2
        return
    if p[0] == "c":
        if t == p:
            yield m
        return
    if t[0] != p[0]:
        return
    if p[0] in UNARY_OPS:
        yield from match(p[1], t[1], m)
        return
    orders = [(t[1], t[2])]
    if p[0] in COMM and t[1] != t[2]:
        orders.append((t[2], t[1]))
    for a, b in orders:
        for m1 in match(p[1], a, m):
            yield from match(p[2], b, m1)


# ---------------------------------------------------------------- bilinen yasalar

def bilinen_yasalar(adaylar=True, once=None):
    """[(kimlik, L, R)]: kütüphane lemmaları ve (isteğe bağlı) Lean'in kanıtladığı geçmiş adaylar.
    `once` (YYYY-AA-GG) verilirse yalnızca o günden önce eklenen kütüphane lemmaları alınır."""
    out = []
    kat = os.path.join(ROOT, "docs", "katalog.json")
    for d in json.load(open(kat, encoding="utf-8")):
        m = re.match(r"^\(([A-Za-z ]+) : Nat\) : (.*)$", d["ifade"].strip())
        if not m or (once and str(d.get("tarih", "")) >= once):
            continue
        body = m.group(2)
        if body.count("=") != 1 or any(s in body for s in ("≤", "↔", "<", "≠")):
            continue
        l, r = body.split("=")
        L, R = parse_lean(l.strip()), parse_lean(r.strip())
        if L is not None and R is not None:
            out.append((d["id"], L, R))
    if adaylar:
        for p in sorted(glob.glob(os.path.join(ROOT, "adaylar", "*", "adaylar.json"))):
            key = os.path.basename(os.path.dirname(p))
            for c in json.load(open(p, encoding="utf-8")).get("adaylar", []):
                if not c.get("lean_kanit") or c["lean"].count("=") != 1:
                    continue
                l, r = c["lean"].split("=")
                L, R = parse_lean(l.strip()), parse_lean(r.strip())
                if L is not None and R is not None:
                    out.append((f"{key}#{c['no']}", L, R))
    return out


class Dizin:
    """Yasaları kök işlemine göre dizinler: eşleme yalnızca aynı kök işlemli yasalarla denenir."""

    def __init__(self, yasalar):
        self.yasalar = yasalar
        self.kok = {}
        for kid, L, R in yasalar:
            for a, b in ((L, R), (R, L)):
                if a[0] in ("v", "c"):
                    continue                       # çıplak değişken/sabit yan: kural olarak kullanılmaz
                if not tvars(b) <= tvars(a):
                    continue                       # sağda yeni değişken: yeniden yazma tanımsız
                self.kok.setdefault(a[0], []).append((kid, a, b))

    def kurallar(self, t):
        return self.kok.get(t[0], [])


_DIZIN = None


def dizin():
    global _DIZIN
    if _DIZIN is None:
        _DIZIN = Dizin(bilinen_yasalar())
    return _DIZIN


# ---------------------------------------------------------------- testler

def ornek_mi(u, v, dz=None):
    """Aday bilinen bir yasanın (iki yanıyla birlikte) örneği mi? Dönen: yasa kimliği ya da None."""
    tu, tv = _t(u), _t(v)
    if tu is None or tv is None:
        return None
    dz = dz or dizin()
    for kid, L, R in dz.yasalar:
        for a, b, x, y in ((L, R, tu, tv), (L, R, tv, tu)):
            for m in match(a, x, {}):
                for _ in match(b, y, m):
                    return kid
    return None


def bir_adim(u, v, dz=None):
    """Bir yandaki tek bir alt terime bilinen bir yasa uygulanınca öteki yan elde ediliyor mu?
    Dönen: (yasa kimliği, yol) ya da None. Kök konumu `ornek_mi` ile örtüşür."""
    tu, tv = _t(u), _t(v)
    if tu is None or tv is None:
        return None
    dz = dz or dizin()
    for x, y in ((tu, tv), (tv, tu)):
        hedef = norm(y)
        for path, sub in positions(x):
            if sub[0] in ("v", "c"):
                continue
            for kid, a, b in dz.kurallar(sub):
                for m in match(a, sub, {}):
                    if norm(replace(x, path, subst(b, m))) == hedef:
                        return kid, path
    return None


_SINIF_ENV = None


def _sinif_env(names):
    global _SINIF_ENV
    if _SINIF_ENV is None:
        _SINIF_ENV = {}
    import zlib
    for nm in names:
        if nm not in _SINIF_ENV:
            rng = np.random.default_rng(zlib.crc32(nm.encode()))   # her ad kendi bağımsız dizisini alır
            n = 600
            _SINIF_ENV[nm] = np.concatenate([rng.integers(0, 6, n // 3), rng.integers(0, 80, n // 3),
                                             rng.integers(0, 5000, n - 2 * (n // 3))]).astype(np.int64)
    return {k: _SINIF_ENV[k] for k in names}


def _soyutla(t, tut, atomlar):
    """`tut` işlemleri dışındaki en dış alt terimleri atom değişkenine çevirir (aynı alt terim → aynı atom)."""
    if t[0] in ("v", "c"):
        return t
    sabitle_carpim = t[0] == "*" and (t[1][0] == "c" or t[2][0] == "c")
    if t[0] in tut or sabitle_carpim:
        return (t[0], _soyutla(t[1], tut, atomlar), _soyutla(t[2], tut, atomlar))
    k = show(norm(t))
    if k not in atomlar:
        atomlar[k] = f"_a{len(atomlar)}"
    return ("v", atomlar[k])


def atomlu_sinif(u, v):
    """Atomlar serbest bırakılınca eşitlik halka ({+, *}) ya da doğrusal ({+, -, min, max}, sabitle çarpım)
    özdeşliği oluyor mu? Dönen: "halka" / "dogrusal" / None. Hiç atom çıkmayan eşitlikler de buraya girer:
    onlar zaten `ring` / `omega` ile kanıtlanan sınıftadır (`sadelik.bilinen_sinif`)."""
    tu, tv = _t(u), _t(v)
    if tu is None or tv is None:
        return None
    for ad, tut in (("halka", {"+", "*"}), ("dogrusal", {"+", "-", "max", "min"})):
        atomlar = {}
        a, b = _soyutla(tu, tut, atomlar), _soyutla(tv, tut, atomlar)
        if norm(a) == norm(b):
            return ad                              # atomlar dışında iki yan aynı: φ (x + y) = φ (y + x) gibi
        env = _sinif_env(sorted(tvars(a) | tvars(b)))
        try:
            va, vb = eval_tree(a, env), eval_tree(b, env)
        except Exception:
            continue
        if (va >= 0).all() and (vb >= 0).all() and np.array_equal(va, vb):
            return ad
    return None


def _korumasiz(t):
    """`max t 1` / `max 1 t` korumalarını t ile değiştirir (t ≥ 1 iken aynı değer)."""
    if t[0] in ("v", "c"):
        return t
    if t[0] == "max" and ("c", 1) in (t[1], t[2]):
        return _korumasiz(t[2] if t[1] == ("c", 1) else t[1])
    if t[0] in UNARY_OPS:
        a = _korumasiz(t[1]); return (t[0], a, a)
    return (t[0], _korumasiz(t[1]), _korumasiz(t[2]))


def sinir_korumasi(u, v, dz=None):
    """Aday yalnızca `max t 1` korumasıyla yazılmış bilinen/boş bir eşitlik mi? Korumalar kaldırılınca
    iki yan aynı ifadeye iniyorsa ya da kalan eşitlik bilinen bir yasanın örneği/bir adımıysa, aday
    t = 0 sınır davranışından başka bir şey söylemez. Örn. `max x 1 = gcd x (max x 1)` → `x = gcd x x`.
    Dönen: gerekçe ya da None."""
    tu, tv = _t(u), _t(v)
    if tu is None or tv is None:
        return None
    a, b = _korumasiz(tu), _korumasiz(tv)
    if (a, b) == (tu, tv):
        return None
    if norm(a) == norm(b):
        return "boş"
    import sadelik
    small = sadelik._small_terms(tvars(a) | tvars(b))
    if sadelik.norm(sadelik.reduce_in_context(a, small, True)) == \
            sadelik.norm(sadelik.reduce_in_context(b, small, True)):
        return "boş"
    dz = dz or dizin()
    k = ornek_mi(a, b, dz) or (bir_adim(a, b, dz) or (None,))[0]
    return k


def neden(u, v, dz=None):
    """Aday yeni değilse kısa bir gerekçe ("örnek: LT-0233", "bir-adım: LT-0012", "atomlu-sınıf: halka"),
    yeniyse None."""
    dz = dz or dizin()
    k = ornek_mi(u, v, dz)
    if k:
        return f"örnek: {k}"
    r = bir_adim(u, v, dz)
    if r:
        return f"bir-adım: {r[0]}"
    s = atomlu_sinif(u, v)
    if s:
        return f"atomlu-sınıf: {s}"
    k = sinir_korumasi(u, v, dz)
    if k:
        return f"sınır-koruması: {k}"
    return None


def yeni_mi(u, v, dz=None):
    return neden(u, v, dz) is None


# ---------------------------------------------------------------- komut satırı

def _gecmis():
    """Geçmiş keşif adaylarını, KENDİLERİNDEN ÖNCE bilinen yasalara karşı tarar: önceki günlerin
    kütüphane lemmaları ve önceki oturumların Lean'in kanıtladığı adayları."""
    paths = sorted(glob.glob(os.path.join(ROOT, "adaylar", "*", "adaylar.json")),
                   key=lambda p: os.path.getmtime(p))
    # oturumları çalıştırılma sırasıyla işle: docs/GUNLUK.md her oturuma çalıştığı anda bir satır ekler;
    # orada olmayanlar tarih ve ek numarasıyla araya yerleşir
    log = os.path.join(ROOT, "docs", "GUNLUK.md")
    satir = {}
    if os.path.exists(log):
        for ln in open(log, encoding="utf-8"):
            m = re.match(r"\|\s*([^|\s]+)\s*\|", ln)
            if m and m.group(1) not in satir:
                satir[m.group(1)] = len(satir)

    def sira(p):
        k = os.path.basename(os.path.dirname(p))
        m = re.match(r"(\d{4}-\d{2}-\d{2})(?:-(.*))?$", k)
        ek = (m.group(2) or "") if m else k
        return ((m.group(1) if m else k), satir.get(k, 10 ** 6),
                int(ek) if ek.isdigit() else (0 if ek == "" else 100), ek)
    paths.sort(key=sira)
    onceki = []
    toplam = kanitli = yeni_degil = kanitli_yeni_degil = 0
    nedenler = {}
    ornekler = []
    for p in paths:
        key = os.path.basename(os.path.dirname(p))
        dz = Dizin(bilinen_yasalar(adaylar=False, once=key[:10]) + onceki)
        ekle = []
        for c in json.load(open(p, encoding="utf-8")).get("adaylar", []):
            if c["lean"].count("=") != 1:
                continue
            u, v = (s.strip() for s in c["lean"].split("="))
            toplam += 1
            r = neden(u, v, dz)
            if c.get("lean_kanit"):
                kanitli += 1
            if r:
                yeni_degil += 1
                nedenler[r.split(":")[0]] = nedenler.get(r.split(":")[0], 0) + 1
                if c.get("lean_kanit"):
                    kanitli_yeni_degil += 1
                    ornekler.append(f"{key}#{c['no']}: {c['lean']}  ←  {r}")
            if c.get("lean_kanit"):
                L, R = parse_lean(u), parse_lean(v)
                if L is not None and R is not None:
                    ekle.append((f"{key}#{c['no']}", L, R))
        onceki += ekle
    print(f"Geçmiş adaylar: {toplam} · yeni değil: {yeni_degil} "
          f"({', '.join(f'{k} {n}' for k, n in sorted(nedenler.items()))})")
    print(f"Lean'in kanıtladıkları: {kanitli} · bunların yeni olmayanı: {kanitli_yeni_degil}")
    for s in ornekler[-15:]:
        print("  ", s)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("esitlik", nargs="*", help="Lean biçiminde eşitlik(ler), ör. \"Nat.gcd x y = Nat.gcd y x\"")
    ap.add_argument("--gecmis", action="store_true", help="geçmiş keşif adaylarını geriye dönük tara")
    a = ap.parse_args()
    if a.gecmis:
        _gecmis()
        return
    for e in a.esitlik:
        if e.count("=") != 1:
            print(f"{e}: tek bir '=' içermeli"); continue
        u, v = (s.strip() for s in e.split("="))
        r = neden(u, v)
        print(f"{e}\n  → {'YENİ' if r is None else 'yeni değil (' + r + ')'}")


if __name__ == "__main__":
    main()
