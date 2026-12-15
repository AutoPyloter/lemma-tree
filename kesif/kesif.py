#!/usr/bin/env python3
"""
Lemma Ağacı — Keşif Motoru v1  (QuickSpec tarzı kontrollü özdeşlik keşfi)

Doğal sayılar üzerinde seçilen işlemlerle (+, -, max, min, *) terimler üretir,
eşit olanları bulur, daha önce bulunanlardan türetilebilenleri budar.

Patlama kontrolü üç katmanda yapılır:
  1. Boyut sınırı      : sadece --boyut düğüme kadar terimler üretilir
  2. Sayısal test       : her terim rastgele girdilerde hesaplanır; sonucu farklı
                          olan çiftler hiç aday olmaz
  3. Eşlik kapanışı     : küçükten büyüğe işlenen adaylardan, önceden kabul edilen
     (congruence closure) yasalardan türetilebilenler atılır → sadece "yeni" kalır

Kullanım:
  python kesif/kesif.py                         # varsayılan: + - max min, boyut 7
  python kesif/kesif.py --ops + max min --sabitler 0 1 --boyut 7
  python kesif/kesif.py --json cikti.json --lean Cikti.lean --z3

Not: Motorun çıktısı ADAYDIR. Kütüphaneye girmeden önce Lean ile kanıtlanmalı
ve Mathlib'e karşı yenilik kontrolünden geçmelidir (bkz. KURALLAR.md).
"""
import argparse
import itertools
import json
import os
import re
import sys

DEPO_KOKU = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
_GUVENLI_AD = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{0,80}$")


def guvenli_yol(yol, taban=None):
    """Yolu çözer ve deponun (ya da verilen tabanın) içinde kaldığını doğrular; dışarıyı gösteren
    (`..`, mutlak yol, sembolik bağ) her yolu reddeder. Komut satırından gelen çıktı yolları için."""
    taban = os.path.realpath(taban or DEPO_KOKU)
    p = os.path.realpath(yol)
    if p != taban and not p.startswith(taban + os.sep):
        raise SystemExit(f"Güvenli olmayan yol (depo dışına çıkıyor): {yol}")
    return p


def guvenli_ad(ad):
    """Klasör/dosya adı olarak kullanılacak tek bir parça (oturum anahtarı gibi): harf, rakam, . _ -,
    `..` içermez."""
    if not isinstance(ad, str) or not _GUVENLI_AD.match(ad) or ".." in ad:
        raise SystemExit(f"Geçersiz ad: {ad!r}")
    return ad
import time

import numpy as np

ALL_OPS = ["+", "-", "max", "min", "*", "gcd", "lcm", "%", "phi", "minfac", "pi"]
# tek argümanlı: phi = Euler φ (Nat.totient), minfac = en küçük asal çarpan (Nat.minFac),
# pi = n'ye kadarki asal sayısı (Nat.primeCounting)
UNARY_OPS = ("phi", "minfac", "pi")
PHI_LIM = 2_000_000                  # φ bu sınırın altında hesaplanır; üstü "geçersiz" (-1) sayılır
FUNC_OPS = ("max", "min", "gcd", "lcm")   # Lean'de fonksiyon olarak yazılanlar
LEAN_NAME = {"max": "max", "min": "min", "gcd": "Nat.gcd", "lcm": "Nat.lcm", "phi": "Nat.totient",
             "minfac": "Nat.minFac", "pi": "Nat.primeCounting"}
SHORT_NAME = {"phi": "φ", "minfac": "minFac", "pi": "π"}
_PHI = None


def phi_table():
    """Euler totient tablosu (elek). φ(0) = 0, Lean'deki Nat.totient ile aynı."""
    global _PHI
    if _PHI is None:
        t = np.arange(PHI_LIM, dtype=np.int64)
        for p in range(2, PHI_LIM):
            if t[p] == p:            # p asal
                t[p::p] -= t[p::p] // p
        _PHI = t
    return _PHI
_MF = None
_PI = None


def minfac_table():
    """En küçük asal çarpan tablosu, Lean'deki Nat.minFac ile aynı: minFac 0 = 2, minFac 1 = 1."""
    global _MF
    if _MF is None:
        t = np.zeros(PHI_LIM, dtype=np.int64)
        for p in range(2, int(PHI_LIM ** 0.5) + 1):
            if t[p] == 0:
                blk = t[p * p::p]
                blk[blk == 0] = p
                t[p * p::p] = blk
        idx = np.arange(PHI_LIM, dtype=np.int64)
        t = np.where(t == 0, idx, t)      # asallar (ve 0, 1) kendisi
        t[0], t[1] = 2, 1
        _MF = t
    return _MF


def pi_table():
    """π(n) = n'ye eşit ya da küçük asal sayısı (Lean: Nat.primeCounting)."""
    global _PI
    if _PI is None:
        mf = minfac_table()
        idx = np.arange(PHI_LIM, dtype=np.int64)
        isp = (mf == idx) & (idx >= 2)
        _PI = np.cumsum(isp).astype(np.int64)
    return _PI


VARS = ["x", "y", "z"]


def _apply(op, a, b):
    if op in UNARY_OPS:
        tbl = {"phi": phi_table, "minfac": minfac_table, "pi": pi_table}[op]()
        ok = (a >= 0) & (a < PHI_LIM)
        return np.where(ok, tbl[np.where(ok, a, 0)], -1)
    with np.errstate(all="ignore"):
        if op == "+": return np.where(a.astype(np.float64) + b > 9.0e18, -1, a + b)
        if op == "-": return np.maximum(a - b, 0)
        if op == "max": return np.maximum(a, b)
        if op == "min": return np.minimum(a, b)
        if op == "*":   # int64 taşması pozitif de sarabilir: float ile sınırı aşanı geçersiz say
            return np.where(a.astype(np.float64) * b > 9.0e18, -1, a * b)
        if op == "gcd": return np.gcd(a, b)
        if op == "lcm":
            g = np.maximum(np.gcd(a, b), 1)
            return np.where((a // g).astype(np.float64) * b > 9.0e18, -1, np.lcm(a, b))
        if op == "%": return np.where(b == 0, a, a % np.where(b == 0, 1, b))   # Lean: x % 0 = x
    raise ValueError(op)


def apply_op(op, a, b):
    """İşlemi uygular; geçersiz değer (-1: taşma ya da φ sınırı) girdiden çıktıya yayılır."""
    bad = (a < 0) | (b < 0)
    r = _apply(op, a, b)
    return np.where(bad | (r < 0), -1, r)


def eval_tree(tree, env):
    if tree[0] == "v":
        return env[tree[1]]
    if tree[0] == "c":
        return np.full(len(next(iter(env.values()))), tree[1], dtype=np.int64)
    a = eval_tree(tree[1], env)
    b = a if tree[2] is tree[1] else eval_tree(tree[2], env)
    return apply_op(tree[0], a, b)


def heavy_check(lean_eq, n=100_000, seed=12345):
    """Adayı çok daha fazla rastgele girdide (küçük, orta, büyük, asal komşuları) yeniden test eder.
    Dönen: True (hiç karşı örnek yok), False (karşı örnek var) ya da None (ayrıştırılamadı)."""
    l_s, r_s = lean_eq.split("=", 1)
    lt_, rt_ = parse_lean(l_s.strip()), parse_lean(r_s.strip())
    if lt_ is None or rt_ is None:
        return None
    rng = np.random.default_rng(seed)
    q = n // 4
    def col():
        return rng.permutation(np.concatenate([
            rng.integers(0, 12, q), rng.integers(0, 120, q), rng.integers(0, 2000, q),
            rng.integers(0, 60000, n - 3 * q)])).astype(np.int64)
    env = {v: col() for v in VARS}
    a, b = eval_tree(lt_, env), eval_tree(rt_, env)
    ok = (a >= 0) & (b >= 0)
    return bool(ok.any() and np.array_equal(a[ok], b[ok]))


def parse_lean(expr):
    """Kütüphanedeki Lean ifadelerinin alt kümesini ayrıştırır:
    değişkenler, doğal sayı sabitleri, + - * (soldan birleşir, * önce), `max a b`, `min a b`.
    Dönen: iç içe demet ("v", ad) | ("c", n) | (op, sol, sağ). Desteklenmeyen biçimde None."""
    import re as _re
    toks = _re.findall(r"\d+|[A-Za-z_][A-Za-z_0-9'.]*|[()+\-*%]", expr)
    if "".join(toks) != _re.sub(r"\s+", "", expr):
        return None
    pos = [0]

    def peek():
        return toks[pos[0]] if pos[0] < len(toks) else None

    def take():
        pos[0] += 1
        return toks[pos[0] - 1]

    def atom():
        t = peek()
        if t is None:
            raise ValueError
        if t == "(":
            take(); e = additive()
            if take() != ")":
                raise ValueError
            return e
        if t.isdigit():
            take(); return ("c", int(t))
        if t in ("Nat.totient", "φ", "Nat.minFac", "Nat.primeCounting"):
            take(); a = atom()
            op = {"Nat.totient": "phi", "φ": "phi", "Nat.minFac": "minfac", "Nat.primeCounting": "pi"}[t]
            return (op, a, a)
        if t in ("max", "min", "Nat.gcd", "gcd", "Nat.lcm", "lcm"):
            take(); a = atom(); b = atom()
            return ("gcd" if "gcd" in t else "lcm" if "lcm" in t else t, a, b)
        if _re.match(r"[A-Za-z_]", t):
            take(); return ("v", t)
        raise ValueError

    def mult():
        e = atom()
        while peek() in ("*", "%"):
            op = take(); e = (op, e, atom())
        return e

    def additive():
        e = mult()
        while peek() in ("+", "-"):
            op = take(); e = (op, e, mult())
        return e
    try:
        e = additive()
        return e if pos[0] == len(toks) else None
    except (ValueError, IndexError):
        return None


def run(ops, consts, maxsize, seed=1, ntest=300, use_z3=False, quiet=False, known=(),
        verify_laws=True):
    """known: kütüphaneden bilinen eşitlikler, [(sol_metin, sağ_metin), ...] Lean sözdiziminde.
    Bunlar budamaya önceden eklenir; motor onlardan türetilebilen hiçbir şeyi önermez (motor v2)."""
    rng = np.random.default_rng(seed)
    K = ntest
    third = K // 3
    VALS = np.stack([
        rng.permutation(np.concatenate([
            rng.integers(0, 6, third), rng.integers(0, 40, third),
            rng.integers(0, 150 if any(o in UNARY_OPS for o in ops) else 1000, K - 2 * third)]))
        for _ in VARS
    ]).astype(np.int64)
    # kenar durumları: her değişken için {0,1,2,3} değerlerinin tüm birleşimleri
    edge = np.array(list(itertools.product(range(4), repeat=len(VARS))), dtype=np.int64).T
    VALS = np.concatenate([edge, VALS], axis=1)
    K = VALS.shape[1]

    node, size, value, nvars = [], [], [], []
    table = {}

    def mk(key, sz, val, vm):
        if key in table:
            return table[key]
        table[key] = len(node)
        node.append(key); size.append(sz); value.append(val); nvars.append(vm)
        return table[key]

    apply = apply_op

    # ---- 1) terim evreni ----
    by_size = {1: []}
    for i, _ in enumerate(VARS):
        by_size[1].append(mk(("v", i), 1, VALS[i], 1 << i))
    for c in consts:
        by_size[1].append(mk(("c", c), 1, np.full(K, c, dtype=np.int64), 0))
    bin_ops = [o for o in ops if o not in UNARY_OPS]
    un_ops = [o for o in ops if o in UNARY_OPS]
    for s in range(2, maxsize + 1):
        by_size[s] = []
        # tek argümanlı işlem, düğüm anahtarında (op, a, a) olarak tutulur
        for op in un_ops:
            for a in by_size[s - 1]:
                by_size[s].append(mk((op, a, a), s, apply(op, value[a], value[a]), nvars[a]))
        for ls in range(1, s - 1):
            rs = s - 1 - ls
            for a in by_size[ls]:
                for b in by_size[rs]:
                    for op in bin_ops:
                        by_size[s].append(mk((op, a, b), s, apply(op, value[a], value[b]),
                                             nvars[a] | nvars[b]))
    N = len(node)

    # ---- 2) parmak izi ile gruplama ----
    classes = {}
    for t in range(N):
        classes.setdefault(value[t].tobytes(), []).append(t)

    def nv(t):
        return bin(nvars[t]).count("1")

    cands = []
    for members in classes.values():
        if len(members) < 2:
            continue
        members.sort(key=lambda t: (size[t], nv(t), t))
        rep = members[0]
        for t in members[1:]:
            cands.append((rep, t))
    raw_pairs = sum(len(m) * (len(m) - 1) // 2 for m in classes.values())
    # önce küçük, aynı boyutta önce GENEL (çok değişkenli) olanlar
    cands.sort(key=lambda p: (size[p[0]] + size[p[1]], -bin(nvars[p[0]] | nvars[p[1]]).count("1"),
                              size[p[1]], p))

    # ---- 3) eşlik kapanışı ----
    parent = list(range(N))
    uses = [[] for _ in range(N)]
    members_of = [[t] for t in range(N)]
    sig = {}
    for t, k in enumerate(node):
        if k[0] in ops:
            uses[k[1]].append(t)
            if k[2] != k[1]:
                uses[k[2]].append(t)
            sig.setdefault((k[0], k[1], k[2]), t)

    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a

    def union(a, b):
        pending = [(a, b)]
        while pending:
            a, b = pending.pop()
            a, b = find(a), find(b)
            if a == b:
                continue
            if len(members_of[a]) < len(members_of[b]):
                a, b = b, a
            parent[b] = a
            members_of[a] += members_of[b]
            moved = uses[b]
            uses[a] += moved
            members_of[b] = []; uses[b] = []
            for p in moved:
                k = node[p]
                s = (k[0], find(k[1]), find(k[2]))
                q = sig.get(s)
                if q is None:
                    sig[s] = p
                elif find(q) != find(p):
                    pending.append((p, q))

    def match(pat, t, sub):
        k = node[pat]
        if k[0] == "v":
            if k in sub:
                return sub[k] == t
            sub[k] = t
            return True
        if k[0] == "c":
            return pat == t
        kt = node[t]
        if kt[0] != k[0]:
            return False
        return match(k[1], kt[1], sub) and match(k[2], kt[2], sub)

    def build(pat, sub):
        k = node[pat]
        if k[0] == "v":
            return sub.get(k)
        if k[0] == "c":
            return pat
        a = build(k[1], sub); b = build(k[2], sub)
        if a is None or b is None:
            return None
        return table.get((k[0], a, b))

    def vars_in(t):
        k = node[t]
        if k[0] == "v": return {t}
        if k[0] == "c": return set()
        return vars_in(k[1]) | vars_in(k[2])

    def instantiate(lhs, rhs):
        lv = {node[t] for t in vars_in(lhs)}
        rv = {node[t] for t in vars_in(rhs)}
        for src, dst, extra in ((lhs, rhs, rv - lv), (rhs, lhs, lv - rv)):
            free = sorted(extra)
            for t in range(N):
                sub = {}
                if not match(src, t, sub):
                    continue
                if free:
                    for combo in itertools.product(by_size[1], repeat=len(free)):
                        s2 = dict(sub)
                        for fv, c in zip(free, combo):
                            s2[fv] = c
                        u = build(dst, s2)
                        if u is not None:
                            union(t, u)
                else:
                    u = build(dst, sub)
                    if u is not None:
                        union(t, u)

    def to_id(tree):
        if tree is None:
            return None
        if tree[0] == "v":
            return table.get(("v", VARS.index(tree[1]))) if tree[1] in VARS else None
        if tree[0] == "c":
            return table.get(("c", tree[1]))
        if tree[0] not in ops:
            return None
        a, b = to_id(tree[1]), to_id(tree[2])
        if a is None or b is None:
            return None
        return table.get((tree[0], a, b))

    def show_lean_id(t, ctx="top"):
        k = node[t]
        if k[0] == "v": return VARS[k[1]]
        if k[0] == "c": return str(k[1])
        if k[0] in UNARY_OPS:
            r = f"{LEAN_NAME[k[0]]} {show_lean_id(k[1], 'arg')}"
            return f"({r})" if ctx == "arg" else r
        if k[0] in FUNC_OPS:
            r = f"{LEAN_NAME[k[0]]} {show_lean_id(k[1], 'arg')} {show_lean_id(k[2], 'arg')}"
            return f"({r})" if ctx == "arg" else r
        r = f"{show_lean_id(k[1], 'infix')} {k[0]} {show_lean_id(k[2], 'infix')}"
        return r if ctx == "top" else f"({r})"

    t0 = time.time()
    # Bilinen yasalar, kendi boyutlarındaki adaylarla aynı sırada devreye girer. Önce
    # eklenirlerse küçük genel yasalar (ör. 0 - x = 0) "türetilebilir" sayılıp hiç
    # örneklenmez ve onların örnekleri yanlışlıkla "yeni" görünür.
    pending_known = []
    for ls, rs in known:
        l, r = to_id(parse_lean(ls)), to_id(parse_lean(rs))
        if l is not None and r is not None:
            pending_known.append((size[l] + size[r], l, r))
    pending_known.sort()
    used_known = len(pending_known)

    def inject_known(upto):
        while pending_known and pending_known[0][0] <= upto:
            _, l, r = pending_known.pop(0)
            if find(l) != find(r):
                union(l, r)
                instantiate(l, r)

    laws = []
    rejected = 0
    for lhs, rhs in cands:
        inject_known(size[lhs] + size[rhs])
        if find(lhs) == find(rhs):
            continue
        # Kanıtsız bir aday budamada kullanılacak: önce geniş sayısal testten geçmeli.
        # Yanlış bir yasa kabul edilirse, ondan "türetilen" doğru keşifler yanlışlıkla elenirdi.
        if verify_laws and heavy_check(f"{show_lean_id(lhs)} = {show_lean_id(rhs)}",
                                       n=20_000) is False:
            rejected += 1
            continue
        laws.append((lhs, rhs))
        union(lhs, rhs)
        instantiate(lhs, rhs)
    elapsed = time.time() - t0

    # ---- yazdırma ----
    def show(t, lean=False):
        k = node[t]
        if k[0] == "v": return VARS[k[1]]
        if k[0] == "c": return str(k[1])
        a, b = show(k[1], lean), show(k[2], lean)
        if k[0] in UNARY_OPS:
            return f"({LEAN_NAME[k[0]]} {a})" if lean else f"{SHORT_NAME[k[0]]}({a})"
        if k[0] in FUNC_OPS:
            return f"({LEAN_NAME[k[0]]} {a} {b})" if lean else f"{k[0]}({a}, {b})"
        return f"({a} {k[0]} {b})"

    def show_lean(t, ctx="top"):
        """Lean sözdizimi: fonksiyon uygulaması infix'ten sıkı bağlar."""
        k = node[t]
        if k[0] == "v": return VARS[k[1]]
        if k[0] == "c": return str(k[1])
        if k[0] in UNARY_OPS:
            s = f"{LEAN_NAME[k[0]]} {show_lean(k[1], 'arg')}"
            return f"({s})" if ctx == "arg" else s
        if k[0] in FUNC_OPS:
            s = f"{LEAN_NAME[k[0]]} {show_lean(k[1], 'arg')} {show_lean(k[2], 'arg')}"
            return f"({s})" if ctx == "arg" else s
        s = f"{show_lean(k[1], 'infix')} {k[0]} {show_lean(k[2], 'infix')}"
        return s if ctx == "top" else f"({s})"

    def strip(s, lean=False):
        if lean and (s.startswith("(max") or s.startswith("(min")):
            return s
        return s[1:-1] if s.startswith("(") and s.endswith(")") else s

    # ---- isteğe bağlı z3 doğrulaması ----
    verified = [None] * len(laws)
    if use_z3:
        import z3
        X = [z3.Int(v) for v in VARS]

        def z(t):
            k = node[t]
            if k[0] == "v": return X[k[1]]
            if k[0] == "c": return z3.IntVal(k[1])
            a, b = z(k[1]), z(k[2])
            if k[0] == "+": return a + b
            if k[0] == "-": return z3.If(a >= b, a - b, 0)
            if k[0] == "max": return z3.If(a >= b, a, b)
            if k[0] == "min": return z3.If(a <= b, a, b)
            if k[0] == "*": return a * b
            raise NotImplementedError(k[0])
        for i, (l, r) in enumerate(laws):
            s = z3.Solver(); s.set("timeout", 5000)
            try:
                z(l); z(r)
            except NotImplementedError:
                continue
            for v in X:
                s.add(v >= 0)
            s.add(z(l) != z(r))
            res = s.check()
            verified[i] = True if res == z3.unsat else (False if res == z3.sat else None)

    out = []
    for i, (l, r) in enumerate(laws):
        vs = sorted({VARS[node[v][1]] for v in vars_in(l) | vars_in(r)})
        out.append({
            "no": i + 1,
            "metin": f"{strip(show(l))} = {strip(show(r))}",
            "lean": f"{show_lean(l)} = {show_lean(r)}",
            "degiskenler": vs,
            "boyut": size[l] + size[r],
            "z3": verified[i],
        })
    stats = {"ops": ops, "sabitler": consts, "boyut": maxsize, "seed": seed,
             "terim": N, "ham_cift": raw_pairs, "aday": len(cands), "yasa": len(laws),
             "bilinen_yasa": used_known, "yanlis_elenen": rejected,
             "budama_sn": round(elapsed, 1)}
    if not quiet:
        print(f"İşlemler: {' '.join(ops)} | sabitler: {consts} | boyut <= {maxsize}")
        print(f"Terim: {N} | testte eşit ham çift: {raw_pairs} | aday: {len(cands)} "
              f"| budama sonrası yasa: {len(laws)} ({elapsed:.1f} sn)\n")
        for e in out:
            mark = {True: "✓", False: "✗ YANLIŞ", None: ""}[e["z3"]] if use_z3 else ""
            print(f"{e['no']:4d}. {e['metin']}   {mark}")
    return stats, out


def binders(vs):
    return f"({' '.join(vs)} : Nat) " if vs else ""


def main():
    ap = argparse.ArgumentParser(description="Lemma Ağacı keşif motoru")
    ap.add_argument("--ops", nargs="+", default=["+", "-", "max", "min"], choices=ALL_OPS)
    ap.add_argument("--sabitler", nargs="*", type=int, default=[0])
    ap.add_argument("--boyut", type=int, default=7, help="5, 7 (9 çok büyür)")
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--z3", action="store_true", help="her yasayı z3 ile doğrula")
    ap.add_argument("--json", help="sonuçları JSON olarak yaz")
    ap.add_argument("--lean", help="sonuçları Lean dosyası olarak yaz (by omega)")
    a = ap.parse_args()
    if a.boyut > 7:
        print("Uyarı: boyut 9 ve üstü milyonlarca terim üretir.", file=sys.stderr)
    stats, out = run(a.ops, a.sabitler, a.boyut, a.seed, use_z3=a.z3)
    if a.json:
        with open(guvenli_yol(a.json), "w") as f:
            json.dump({"istatistik": stats, "yasalar": out}, f, ensure_ascii=False, indent=1)
    if a.lean:
        with open(guvenli_yol(a.lean), "w") as f:
            f.write("-- Keşif motoru çıktısı (ADAY). Kütüphaneye girmeden önce gözden geçirilmeli.\n\n")
            for e in out:
                f.write(f"theorem aday_{e['no']} {binders(e['degiskenler'])}: {e['lean']} := by omega\n\n")


if __name__ == "__main__":
    main()
