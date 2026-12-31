#!/usr/bin/env python3
"""Türetme motoru: kütüphanedeki lemmaları ZİNCİRLEYEREK yeni eşitlikler kurar.

Fikir: her lemma, değişkenleri küçük terimlerle değiştirilince bir "kenar" verir
(u = m). Aynı ara terim m üzerinden iki farklı lemma birleşirse u = v elde edilir ve
kanıtı doğrudan `(A ..).trans (B ..)` olur. Sonra kütüphane KAPALIYKEN (yalnızca omega,
grind, simp...) aynı eşitlik kanıtlanabiliyor mu diye bakılır:

  * kütüphanesiz de kanıtlanıyorsa → "kolay" (ağaca katkısı düşük)
  * yalnızca zincirle kanıtlanıyorsa → "kütüphane gerekli" (ağaca gerçek bir nesil ekler)

Kullanım:
  python3 scripts/turet.py --en-fazla 300 --cikti adaylar/turet-2026-12-09
  python3 scripts/turet.py --lean-yok          # yalnızca adayları say/listele
"""
import argparse, itertools, json, os, re, sys
from collections import defaultdict, deque

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "kesif")); sys.path.insert(0, os.path.join(ROOT, "scripts"))
from kesif import parse_lean, UNARY_OPS, LEAN_NAME, guvenli_yol  # noqa: E402

VARS = ("x", "y", "z")
COMPOUND = (("+", ("v", "x"), ("v", "y")), ("*", ("v", "x"), ("v", "y")),
            ("min", ("v", "x"), ("v", "y")), ("max", ("v", "x"), ("v", "y")),
            ("-", ("v", "x"), ("v", "y")), ("-", ("v", "y"), ("v", "x")))
INFIX = {"+", "-", "*", "%"}
PREFIX = {"max": "max", "min": "min", "gcd": "Nat.gcd", "lcm": "Nat.lcm"}


def show(t):
    if t[0] == "v": return t[1]
    if t[0] == "c": return str(t[1])
    if t[0] in UNARY_OPS: return f"({LEAN_NAME[t[0]]} {show(t[1])})"
    if t[0] in INFIX: return f"({show(t[1])} {t[0]} {show(t[2])})"
    return f"({PREFIX[t[0]]} {show(t[1])} {show(t[2])})"


def size(t):
    return 1 if t[0] in ("v", "c") else 1 + size(t[1]) + (0 if t[0] in UNARY_OPS else size(t[2]))


def tvars(t, acc=None):
    acc = [] if acc is None else acc
    if t[0] == "v":
        if t[1] not in acc: acc.append(t[1])
    elif t[0] != "c":
        tvars(t[1], acc)
        if t[0] not in UNARY_OPS: tvars(t[2], acc)
    return acc


def degenerate(t):
    """max a a, min a a, a - a, gcd a a, lcm a a gibi kendiliğinden sadeleşen alt terim var mı?"""
    if t[0] in ("v", "c"): return False
    if t[0] in UNARY_OPS: return degenerate(t[1])
    if t[0] in ("max", "min", "-", "gcd", "lcm", "%") and t[1] == t[2]: return True
    return degenerate(t[1]) or degenerate(t[2])


def subst(t, m):
    if t[0] == "v": return m[t[1]]
    if t[0] == "c": return t
    if t[0] in UNARY_OPS: a = subst(t[1], m); return (t[0], a, a)
    return (t[0], subst(t[1], m), subst(t[2], m))


def canon(u, v):
    """Değişken adlarından ve yönden bağımsız anahtar."""
    def ren(a, b):
        order = tvars(b, tvars(a))
        m = {o: ("v", n) for o, n in zip(order, "abcdefgh")}
        return show(subst(a, m)) + " = " + show(subst(b, m))
    return min(ren(u, v), ren(v, u))


def load_lemmas():
    out = []
    for d in json.load(open(os.path.join(ROOT, "docs", "katalog.json"))):
        m = re.match(r"^\(([a-z ]+) : Nat\) : (.*)$", d["ifade"].strip())
        if not m or "=" not in m.group(2): continue
        l, r = m.group(2).split("=", 1)
        L, R = parse_lean(l.strip()), parse_lean(r.strip())
        if L is None or R is None: continue
        out.append(dict(id=d["id"], ad=d["ad"], vs=m.group(1).split(), L=L, R=R))
    return out


def build_graph(lemmas, maxsize):
    """Düğüm: terim metni. Kenar: (komşu, lemma, argümanlar, ters mi)."""
    choices = [("v", v) for v in VARS] + list(COMPOUND)
    adj, tree_of, inst_keys = defaultdict(list), {}, set()
    for lm in lemmas:
        for args in itertools.product(choices, repeat=len(lm["vs"])):
            m = dict(zip(lm["vs"], args))
            a, b = subst(lm["L"], m), subst(lm["R"], m)
            if a == b or size(a) > maxsize or size(b) > maxsize: continue
            if degenerate(a) or degenerate(b): continue
            sa, sb = show(a), show(b)
            tree_of[sa], tree_of[sb] = a, b
            argstr = " ".join(show(x) for x in args)
            adj[sa].append((sb, lm, argstr, False)); adj[sb].append((sa, lm, argstr, True))
            inst_keys.add(canon(a, b))
    return adj, tree_of, inst_keys


def proof_of(e):
    _, lm, args, rev = e
    p = f"({lm['ad']} {args})"
    return p + ".symm" if rev else p


def derive(lemmas, maxsize=11, maxside=9):
    adj, tree_of, inst_keys = build_graph(lemmas, maxsize)
    known = {canon(lm["L"], lm["R"]) for lm in lemmas}
    best = {}
    for u in adj:
        for e1 in adj[u]:
            mid = e1[0]
            for e2 in adj[mid]:
                v = e2[0]
                if v == u or e2[1]["id"] == e1[1]["id"]: continue
                tu, tv, tm = tree_of[u], tree_of[v], tree_of[mid]
                if size(tu) > maxside or size(tv) > maxside: continue
                vs = tvars(tv, tvars(tu))
                if len(vs) < 2: continue
                if not set(tvars(tm)) <= set(vs): continue
                k = canon(tu, tv)
                if k in known or k in inst_keys: continue
                score = (size(tu) + size(tv), len(vs))
                if k not in best or score < best[k]["score"]:
                    best[k] = dict(score=score, u=u, v=v, vs=sorted(vs),
                                   kaynak=[e1[1]["id"], e2[1]["id"]],
                                   kanit=f"exact {proof_of(e1)}.trans {proof_of(e2)}")
    return list(best.values())


def derive_k(lemmas, maxsize=11, maxside=9, steps=4):
    """v2: en fazla `steps` lemmalık zincirler. Her (u, v) çifti için EN KISA zinciri bulur
    (genişlik öncelikli arama); böylece `adim` gerçekten gereken en az lemma sayısıdır."""
    adj, tree_of, inst_keys = build_graph(lemmas, maxsize)
    known = {canon(lm["L"], lm["R"]) for lm in lemmas}
    best = {}
    for u in adj:
        tu = tree_of[u]
        if size(tu) > maxside: continue
        prev = {u: None}
        frontier = [u]
        for depth in range(1, steps + 1):
            nxt = []
            for a in frontier:
                for e in adj[a]:
                    b = e[0]
                    if b in prev: continue
                    prev[b] = (a, e); nxt.append(b)
                    if depth < 2: continue
                    tv = tree_of[b]
                    if size(tv) > maxside: continue
                    path, c = [], b
                    while prev[c] is not None:
                        path.append(prev[c][1]); c = prev[c][0]
                    path.reverse()
                    vs = tvars(tv, tvars(tu))
                    if len(vs) < 2: continue
                    if any(not set(tvars(tree_of[x[0]])) <= set(vs) for x in path[:-1]): continue
                    if len({x[1]["id"] for x in path}) < 2: continue
                    k = canon(tu, tv)
                    if k in known or k in inst_keys: continue
                    score = (depth, size(tu) + size(tv))
                    if k in best and best[k]["score"] <= score: continue
                    proof = proof_of(path[0])
                    for x in path[1:]:
                        proof = f"({proof}).trans {proof_of(x)}"
                    best[k] = dict(score=score, adim=depth, u=u, v=b, vs=sorted(vs),
                                   kaynak=[x[1]["id"] for x in path], kanit=f"exact {proof}")
            frontier = nxt
    return list(best.values())


def pick_by_steps(cands, n):
    """Her zincir uzunluğundan eşit pay; uzun zincirler öne."""
    by = defaultdict(list)
    for c in cands: by[c["adim"]].append(c)
    out = []
    share = max(1, n // max(1, len(by)))
    for d in sorted(by, reverse=True):
        out += pick(by[d], share)
    return out[:n]


def pick(cands, n):
    """Her lemma çiftinden önce en küçüğü al; çeşitlilik için çift başına sınır."""
    cands.sort(key=lambda c: c["score"])
    per, out = defaultdict(int), []
    for lim in (1, 2, 4):
        for c in cands:
            pair = tuple(sorted(c["kaynak"]))
            if len(out) >= n: return out
            if per[pair] < lim and c not in out:
                per[pair] += 1; out.append(c)
    return out


def gecmis_hedefler():
    """Önceki türetme turlarında Lean'e gönderilmiş hedefler: {iki yanın kümesi (yönden bağımsız): sınıf}.
    Bir hedef bir kez "kolay" çıktıysa öyle kalır (kütüphanesiz kanıt taktik eklenince kaybolmaz)."""
    import glob
    out = {}
    for p in sorted(glob.glob(os.path.join(ROOT, "adaylar", "turetme-*", "turetme.json"))):
        try:
            with open(p, encoding="utf-8") as f:
                d = json.load(f)
        except (OSError, ValueError):
            continue
        for c in d.get("adaylar", []):
            k = frozenset((c.get("u"), c.get("v")))
            if out.get(k) != "kolay":
                out[k] = c.get("sinif")
    return out


def yenilik_suz(cands, n, gecmis=None, terfi=False):
    """Ağaç yenilik testi (scripts/agac_yenilik.py): kütüphanedeki ya da daha önce kanıtlanmış bir yasanın
    örneği / bir adımı olan, atomlu halka-doğrusal özdeşliğe ya da max t 1 korumalı tekrara inen adayları
    Lean'e göndermeden eler. `terfi` açıksa otomatik eklemenin Lean gerektirmeyen bütün ölçütleri de burada uygulanır
    (`terfi_engeli`): kütüphaneye giremeyecek aday Lean'de denenmez. Sırayı koruyarak en fazla n aday, gerekçe
    sayımlarını ve bakılan aday sayısını döndürür."""
    import agac_yenilik
    out, elenen = [], defaultdict(int)
    bakilan = 0
    if n <= 0:
        return out, dict(elenen), bakilan
    dz = agac_yenilik.dizin()
    gecmis = gecmis or {}
    for c in cands:
        bakilan += 1
        # Daha önceki bir turda kütüphanesiz kanıtlanmış hedefi yeniden deneme (Dot'un önerisi: son iki turda
        # 120 hedeften 22'si tekrardı; tüm turlarda 4645 denemenin 1789'u önceden "kolay" çıkmış bir hedefti)
        if gecmis.get(frozenset((c["u"], c["v"]))) == "kolay":
            elenen["tekrar"] += 1
            continue
        r = terfi_engeli(c) if terfi else agac_yenilik.neden(c["u"], c["v"], dz)
        if r:
            elenen[r.split(":")[0]] += 1
            continue
        out.append(c)
        if len(out) >= n:
            break
    return out, dict(elenen), bakilan


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--en-fazla", type=int, default=200)
    ap.add_argument("--boyut", type=int, default=9, help="her yanın en fazla düğüm sayısı")
    ap.add_argument("--cikti", default=None)
    ap.add_argument("--lean-yok", action="store_true")
    ap.add_argument("--adim", type=int, default=2, help="en uzun zincir (2 = v1)")
    ap.add_argument("--en-az-adim", type=int, default=2, help="bundan kısa zincirleri deneme")
    ap.add_argument("--terfi", type=int, default=0,
                    help="yalnızca kütüphaneyle kanıtlananlardan en fazla N tanesini kütüphaneye otomatik ekle")
    ap.add_argument("--karistir", type=int, default=None,
                    help="seçimi bu tohumla karıştır (her turda farklı adaylar denensin)")
    ap.add_argument("--tekrar-dene", action="store_true",
                    help="önceki turlarda kütüphanesiz kanıtlanmış hedefleri de yeniden dene")
    ap.add_argument("--odak", default=None, help="yalnızca bu ID ve sonrasındaki bir lemmayı kullanan zincirler (ör. LT-0126)")
    a = ap.parse_args()
    lemmas = load_lemmas()
    if a.adim <= 2:
        cands = derive(lemmas, maxsize=a.boyut + 2, maxside=a.boyut)
        for c in cands: c["adim"] = 2
        sel = pick(cands, 3 * a.en_fazla)
    else:
        cands = derive_k(lemmas, maxsize=a.boyut + 2, maxside=a.boyut, steps=a.adim)
        pool = [c for c in cands if c["adim"] >= a.en_az_adim]
        if a.odak:
            pool = [c for c in pool if any(k >= a.odak for k in c["kaynak"])]
        if a.karistir is not None:
            import random
            rnd = random.Random(a.karistir)
            for c in pool:
                c["score"] = (rnd.random(),)
        sel = pick_by_steps(pool, 3 * a.en_fazla)
        # zincir uzunluğu payları dolmazsa ya da süzgeç çok aday elerse havuzun geri kalanıyla tamamla
        secili = {id(c) for c in sel}
        sel += sorted((c for c in pool if id(c) not in secili), key=lambda c: c["score"])
    sel, elenen, bakilan = yenilik_suz(sel, a.en_fazla, None if a.tekrar_dene else gecmis_hedefler(),
                                       terfi=a.terfi > 0)
    dist = defaultdict(int)
    for c in cands: dist[c["adim"]] += 1
    print(f"{len(lemmas)} lemma → {len(cands)} türetilmiş aday · zincir uzunluğuna göre: "
          + ", ".join(f"{d} lemma: {dist[d]}" for d in sorted(dist)))
    n_eski = sum(elenen.values())
    print(f"Yenilik testi: {bakilan} aday incelendi, {n_eski} tanesi ağaçta zaten vardı, eklenemezdi ya da "
          "önceki turda denenmişti"
          + (" (" + ", ".join(f"{k} {v}" for k, v in sorted(elenen.items())) + ")" if elenen else "")
          + f" → Lean'e {len(sel)} yeni aday")
    for c in sel:
        c["ifade"] = f"({' '.join(c['vs'])} : Nat) : {c['u']} = {c['v']}"
    if a.lean_yok:
        for c in sel[:25]: print(" ", c["kaynak"], c["u"], "=", c["v"])
        return
    if not sel:
        # Havuz tükenmiş: kütüphane değişmeden yeniden denemek aynı sonucu verir. Kayıt da yazılmaz (boş PR olmasın).
        print("Eklenebilecek yeni aday yok; Lean çalıştırılmadı.")
        return
    from leanutil import prove_each, DEFAULT_TACTICS
    stmts = [c["ifade"] for c in sel]
    res = {}
    for g in range(0, len(stmts), 40):
        part = stmts[g:g + 40]
        res.update({g + i: t for i, t in prove_each(part).items()})
    hard = [i for i in range(len(sel)) if i not in res]
    chain = {}
    for g in range(0, len(hard), 20):
        part = hard[g:g + 20]
        got = prove_each([stmts[i] for i in part], tactics=(),
                         header="import Mathlib\nimport LemmaTree",
                         extra=lambda j, part=part: sel[part[j]]["kanit"])
        chain.update({part[j]: t for j, t in got.items()})
    for i, c in enumerate(sel):
        c.pop("score", None)
        c["sinif"] = ("kolay" if i in res else "kutuphane-gerekli" if i in chain else "kanitlanamadi")
        c["lean_kanit"] = res.get(i) or chain.get(i)
    n_easy = sum(c["sinif"] == "kolay" for c in sel); n_lib = sum(c["sinif"] == "kutuphane-gerekli" for c in sel)
    print(f"Lean: {n_easy} kütüphanesiz kanıtlandı · {n_lib} yalnızca kütüphaneyle · "
          f"{len(sel) - n_easy - n_lib} kanıtlanamadı")
    for d in sorted({c["adim"] for c in sel}):
        g = [c for c in sel if c["adim"] == d]
        print(f"  {d} lemmalık zincir: {len(g)} denendi · "
              f"{sum(c['sinif'] == 'kutuphane-gerekli' for c in g)} yalnızca kütüphaneyle")
    cikti = guvenli_yol(a.cikti) if a.cikti else None   # kütüphaneye dokunmadan önce doğrula
    eklenen = promote(sel, a.terfi) if a.terfi else []
    if cikti:
        os.makedirs(cikti, exist_ok=True)
        with open(guvenli_yol(os.path.join(cikti, "turetme.json")), "w") as f:
            json.dump(dict(toplam_aday=len(cands), secilen=len(sel), agacta_var=elenen, kolay=n_easy,
                           kutuphane_gerekli=n_lib, eklenen=eklenen, adaylar=sel),
                      f, ensure_ascii=False, indent=1)
        md = [f"# Türetme turu · {os.path.basename(a.cikti.rstrip('/'))}", "",
              f"{len(lemmas)} lemmadan {len(cands)} zincir adayı · {len(sel)} tanesi Lean'de denendi · "
              f"**{n_easy}** kütüphanesiz kanıtlandı · **{n_lib}** yalnızca kütüphaneyle kanıtlandı", "",
              f"Ağaç yenilik testi: {n_eski} aday ağaçta zaten olduğu, kütüphaneye eklenemeyeceği ya da önceki bir "
              "turda kolay çıktığı için Lean'e gönderilmedi"
              + (" (" + ", ".join(f"{k} {v}" for k, v in sorted(elenen.items())) + ")" if elenen else "") + ".", ""]
        for d in sorted({c["adim"] for c in sel}):
            g = [c for c in sel if c["adim"] == d]
            md.append(f"- {d} lemmalık zincir: {len(g)} denendi, "
                      f"{sum(c['sinif'] == 'kutuphane-gerekli' for c in g)} yalnızca kütüphaneyle")
        md += ["", "## Kütüphaneye eklenenler", ""]
        md += [f"- **{e['id']}** `{e['ifade']}` ← {', '.join(e['kaynak'])}" for e in eklenen] or ["- (yok)"]
        with open(guvenli_yol(os.path.join(cikti, "README.md")), "w", encoding="utf-8") as f:
            f.write("\n".join(md) + "\n")


_SMALL = None


def simple_level(side):
    """Yanın sayısal değeri hangi basitlikte bir terime eşit? 1: atom ya da tek işlem (x, min x y, ebob x y...),
    2: iki işlem (ebob x (z*y) ...), 3: daha karmaşık. İki yanı da 1. düzeyde olan aday "aynı basit şeyin
    iki kılığı"dır ve eklenmez; 2. düzeydekiler daha geride sıralanır."""
    disguised_simple(side)
    from kesif import eval_tree
    import numpy as np
    t = parse_lean(side)
    if t is None:
        return 3
    rng = np.random.default_rng(7)
    env = {v: rng.integers(0, 40, 400).astype(np.int64) for v in ("x", "y", "z")}
    try:
        fp = eval_tree(t, env).tobytes()
    except Exception:
        return 3
    return 1 if fp in _SMALL1 else 2 if fp in _SMALL else 3


_SMALL1 = set()


def disguised_simple(side):
    """Yan, sayısal olarak çok basit bir terime (x, min x y, ebob x y, x + y, 0, 1 ...) eşit mi?
    İki yanı da böyle olan aday, "aynı basit şeyin iki kılığı"dır; ağaca değer katmaz."""
    global _SMALL, _SMALL1
    import numpy as np
    from kesif import eval_tree, ALL_OPS
    rng = np.random.default_rng(7)
    env = {v: rng.integers(0, 40, 400).astype(np.int64) for v in ("x", "y", "z")}
    if _SMALL is None:
        atoms = [("v", v) for v in ("x", "y", "z")] + [("c", 0), ("c", 1)]
        terms = list(atoms)
        for op in ALL_OPS:
            if op in UNARY_OPS:
                terms += [(op, a, a) for a in atoms]
            else:
                terms += [(op, a, b) for a in atoms for b in atoms]
        level1 = [t for t in terms if t[0] not in ("v", "c")]
        for t in terms:
            try:
                _SMALL1.add(eval_tree(t, env).tobytes())
            except Exception:
                pass
        for op in ALL_OPS:
            if op in UNARY_OPS:
                continue
            for a in atoms:
                for t in level1:
                    terms += [(op, a, t), (op, t, a)]
        _SMALL = set()
        for t in terms:
            try:
                _SMALL.add(eval_tree(t, env).tobytes())
            except Exception:
                pass
    t = parse_lean(side)
    if t is None:
        return False
    try:
        return eval_tree(t, env).tobytes() in _SMALL
    except Exception:
        return False


COMM = {"+", "*", "max", "min", "gcd", "lcm"}


def norm(t):
    """Değişmeli işlemlerin argümanlarını sıralar (x + y ile y + x aynı olsun)."""
    if t[0] in ("v", "c"):
        return t
    if t[0] in UNARY_OPS:
        a = norm(t[1]); return (t[0], a, a)
    a, b = norm(t[1]), norm(t[2])
    if t[0] in COMM and show(b) < show(a):
        a, b = b, a
    return (t[0], a, b)


def eq_keys(u, v):
    """Değişken adı/sırası, yön ve değişmelilik farklarından bağımsız anahtarlar."""
    tu, tv = parse_lean(u), parse_lean(v)
    if tu is None or tv is None:
        return set()
    vs = tvars(tv, tvars(tu))
    out = set()
    for perm in itertools.permutations(vs):
        m = {o: ("v", n) for o, n in zip(vs, perm)}
        a, b = show(norm(subst(tu, m))), show(norm(subst(tv, m)))
        out.add(min(a + " = " + b, b + " = " + a))
    return out


_KUTUPHANE = None


def _kutuphane_anahtarlari():
    """(sadeleşmiş anahtarlar, yazım anahtarları): kütüphanedeki lemmaların aynısını yakalamak için."""
    global _KUTUPHANE
    if _KUTUPHANE is None:
        import sadelik
        sade, yazim = set(), set()
        for lm in load_lemmas():
            sade |= sadelik.indirgenmis_anahtarlar(lm["L"], lm["R"])
            sade |= sadelik.indirgenmis_anahtarlar(lm["R"], lm["L"])
            yazim |= eq_keys(show(lm["L"]), show(lm["R"]))
        _KUTUPHANE = (sade, yazim)
    return _KUTUPHANE


def terfi_engeli(c):
    """Otomatik eklemenin Lean gerektirmeyen ölçütleri: aday kütüphaneye giremeyecekse kısa gerekçe, girebilecekse
    None. En ucuz ölçüt önce. `c["_lvl"]` alanını da doldurur."""
    import agac_yenilik
    import sadelik
    u, v = c["u"], c["v"]
    c["_lvl"] = min(simple_level(u), simple_level(v))
    if c["_lvl"] < 3:                       # yalnızca gerçekten karmaşık eşitlikler
        return "basit-kılık"
    if sadelik.onemsiz(u, v):               # iki yan aynı basit ifadeye iniyor
        return "sadeleşen"
    if sadelik.ozel_durum(u, v):            # keyfi yerine koyma: genel bir sonucun özel durumu
        return "özel-durum"
    if sadelik.uc_durum(u, v):
        return "uç-durum"
    if sadelik.bilinen_sinif(u, v):
        return "bilinen-sınıf"
    sade, yazim = _kutuphane_anahtarlari()
    if sadelik.indirgenmis_anahtarlar(u, v) & sade or eq_keys(u, v) & yazim:
        return "kütüphanede-var"            # değişken sırası, yazım ya da sadeleşme farkı dışında aynısı
    return agac_yenilik.neden(u, v)


def promote(sel, n):
    """Yalnızca kütüphaneyle kanıtlanan adaylardan en fazla n tanesini kütüphaneye ekler.
    Çeşitlilik: aynı kaynak kümesinden ya da aynı yan ifadeyi paylaşan iki aday seçilmez.
    Öncelik: en yeni lemmayı kullanan (ağacı derinleştiren), sonra uzun zincir, sonra kısa ifade.
    Mathlib'de `exact?` ile bulunan aday eklenmez."""
    import hashlib
    import lt
    from leanutil import mathlib_search
    pool = [c for c in sel if c["sinif"] == "kutuphane-gerekli"]
    # Lean'den önce de uygulanır (`yenilik_suz`); burada `--terfi` sonradan ya da başka yoldan gelen adaylara güvence
    pool = [c for c in pool if not terfi_engeli(c)]
    pool.sort(key=lambda c: (-c["_lvl"], -max(int(k[3:]) for k in c["kaynak"]), -c["adim"],
                             len(c["u"]) + len(c["v"])))
    chosen, fams, sides = [], set(), set()
    yasalar = list(agac_yenilik.dizin().yasalar)
    for c in pool:
        fam = frozenset(c["kaynak"])
        if fam in fams or c["u"] in sides or c["v"] in sides:
            continue
        # aynı turda seçilen bir adayın örneği / bir adımı olan ikinci aday da eklenmesin
        if chosen and not agac_yenilik.yeni_mi(c["u"], c["v"], agac_yenilik.Dizin(yasalar)):
            continue
        chosen.append(c); fams.add(fam); sides |= {c["u"], c["v"]}
        yasalar.append((f"tur#{len(chosen)}", parse_lean(c["u"]), parse_lean(c["v"])))
        if len(chosen) >= 3 * n:
            break
    if not chosen:
        return []
    found = mathlib_search([c["ifade"] for c in chosen])
    chosen = [c for c, f in zip(chosen, found) if not f][:n]
    kat = {d["id"]: d for d in json.load(open(os.path.join(ROOT, "docs", "katalog.json")))}
    out = []
    for c in chosen:
        srcs = list(dict.fromkeys(c["kaynak"]))
        mods = [kat[i]["yol"].replace(".lean", "").replace("/", ".") for i in srcs]
        area = kat[max(srcs)]["alan"]
        stmt = f"{c['u']} = {c['v']}"
        name = "turet_" + hashlib.sha1(stmt.encode()).hexdigest()[:8]
        path = lt.create(area, name, "Türetilmiş: " + " + ".join(srcs), stmt, f"({' '.join(c['vs'])} : Nat)",
                         "Lemma Ağacı türetme motoru", "AutoPyloter", "turetme-motoru",
                         ["turetme", f"zincir-{c['adim']}", "otomatik"], c["lean_kanit"], mods,
                         f"Türetme motoru {', '.join(c['kaynak'])} lemmalarını {c['adim']} adımlık en kısa "
                         "zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve "
                         "durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.")
        lid = "LT-" + os.path.basename(path)[2:6]
        out.append(dict(id=lid, ifade=stmt, kaynak=srcs))
        print(f"  + {lid} {stmt}")
    return out


if __name__ == "__main__":
    main()
