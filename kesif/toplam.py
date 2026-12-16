#!/usr/bin/env python3
"""Toplam (Σ) motoru: aritmetik toplam özdeşlikleri arar.

İki tür toplam:
  Σk  :  S_f(n) = Σ_{k=1..n} f(k, n)           (Lean: ∑ k ∈ Finset.Icc 1 n, f)
  Σd  :  D_f(n) = Σ_{d ∣ n} f(d, n, e)  e = n/d  (Lean: ∑ d ∈ n.divisors, f)

f'ler küçük terimlerdir (mevcut işlemler: + − × mod ebob ekok min max φ minFac). Her toplam n = 1..N için
hesaplanır ve şunlarla karşılaştırılır: diğer toplamlar ve n'nin basit fonksiyonları (τ(n), σ(n) dahil).

Önemsizlik elemeleri:
  * f, toplama değişkenine (k ya da d) bağlı değilse atlanır (toplam = n·f(n) ya da τ(n)·f(n)).
  * Toplama bölgesinde aynı değerleri veren f'ler tek temsilciye indirgenir (terim terim eşit toplamlar).
  * Σk için k ↦ n+1−k, Σd için d ↦ n/d yansımasıyla elde edilen eşitlikler atlanır.

Kullanım:
  python3 kesif/toplam.py --boyut 5 --N 60 --kontrol 1500 --cikti adaylar/toplam-...
"""
import argparse
import itertools
import json
import os
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from kesif import apply_op, eval_tree, phi_table, minfac_table, PHI_LIM, guvenli_yol  # noqa: E402

BIN = ["+", "-", "*", "%", "gcd", "lcm", "min", "max"]
AYNI = False   # aynı türden iki toplamın eşitliği (Σk=Σk, Σd=Σd): çoğu yansıma/doğrusallık oyunu; --ayni ile açılır
UN = ["phi", "minfac"]
LEAN = {"+": "+", "-": "-", "*": "*", "%": "%", "gcd": "Nat.gcd", "lcm": "Nat.lcm", "min": "min", "max": "max",
        "phi": "Nat.totient", "minfac": "Nat.minFac", "sigma": "Nat.divisors_sum", "tau": "Nat.divisors_card"}


# ---- aritmetik fonksiyon tabloları (yalnızca n'nin fonksiyonları için) --------------------------------
def divisor_tables(M):
    tau = np.zeros(M + 1, dtype=np.int64)
    sig = np.zeros(M + 1, dtype=np.int64)
    for d in range(1, M + 1):
        tau[d::d] += 1
        sig[d::d] += d
    return tau, sig


def ev(t, env, extra=None):
    """eval_tree + σ, τ (yalnızca n'nin fonksiyonlarında)."""
    if t[0] in ("sigma", "tau"):
        a = ev(t[1], env, extra)
        tau, sig = extra
        tbl = sig if t[0] == "sigma" else tau
        ok = (a >= 0) & (a < len(tbl))
        return np.where(ok, tbl[np.clip(a, 0, len(tbl) - 1)], -1)
    if t[0] in ("v", "c"):
        return eval_tree(t, env)
    if t[0] in UN:
        a = ev(t[1], env, extra)
        return apply_op(t[0], a, a)
    return apply_op(t[0], ev(t[1], env, extra), ev(t[2], env, extra))


def size(t):
    if t[0] in ("v", "c"): return 1
    if t[0] in UN or t[0] in ("sigma", "tau"): return 1 + size(t[1])
    return 1 + size(t[1]) + size(t[2])


def uses(t, v):
    if t[0] == "v": return t[1] == v
    if t[0] == "c": return False
    if t[0] in UN or t[0] in ("sigma", "tau"): return uses(t[1], v)
    return uses(t[1], v) or uses(t[2], v)


def show(t, lean=True):
    if t[0] == "v": return t[1]
    if t[0] == "c": return str(t[1])
    if t[0] == "sigma":
        return f"(∑ i ∈ Nat.divisors {show(t[1])}, i)" if lean else f"σ({show(t[1], False)})"
    if t[0] == "tau":
        return f"(Nat.divisors {show(t[1])}).card" if lean else f"τ({show(t[1], False)})"
    if t[0] in UN:
        return f"({LEAN[t[0]]} {show(t[1])})" if lean else f"{ {'phi': 'φ', 'minfac': 'minFac'}[t[0]]}({show(t[1], False)})"
    if t[0] in ("+", "-", "*", "%"):
        return f"({show(t[1], lean)} {t[0]} {show(t[2], lean)})"
    nm = LEAN[t[0]] if lean else {"gcd": "ebob", "lcm": "ekok"}.get(t[0], t[0])
    return f"({nm} {show(t[1], lean)} {show(t[2], lean)})"


def enumerate_terms(atoms, maxsize, env, bins=BIN, uns=UN, extra=None):
    """Boyuta göre terimler; aynı değerleri veren terimlerden yalnızca en küçüğü tutulur."""
    seen, by_size, out = set(), {}, []

    def add(t, s):
        try:
            v = ev(t, env, extra)
        except Exception:
            return
        if (v < 0).any():
            return
        key = v.tobytes()
        if key in seen:
            return
        seen.add(key)
        by_size.setdefault(s, []).append(t)
        out.append((t, v))

    for a in atoms:
        add(a, 1)
    for s in range(2, maxsize + 1):
        for u in uns:
            for a in by_size.get(s - 1, []):
                add((u, a, a), s)
        for ls in range(1, s - 1):
            rs = s - 1 - ls
            for op in bins:
                for a in by_size.get(ls, []):
                    for b in by_size.get(rs, []):
                        if op in ("+", "*", "gcd", "lcm", "min", "max") and ls == rs and id(a) > id(b):
                            continue
                        add((op, a, b), s)
    return out


# ---- toplam bölgeleri ------------------------------------------------------------------------------------
def k_domain(N):
    ks, ns = [], []
    for n in range(1, N + 1):
        ks += list(range(1, n + 1)); ns += [n] * n
    ks, ns = np.array(ks, dtype=np.int64), np.array(ns, dtype=np.int64)
    starts = np.concatenate([[0], np.cumsum(np.arange(1, N + 1))[:-1]])
    refl = np.array([s + (n - k) for n in range(1, N + 1) for s, k in [(0, 0)] for _ in [0]][:0])  # yer tutucu
    # yansıma: k ↦ n+1−k
    idx = []
    for n in range(1, N + 1):
        base = (n - 1) * n // 2
        idx += [base + (n - k) for k in range(1, n + 1)]
    return {"k": ks, "n": ns}, starts, np.array(idx)


def d_domain(N):
    ds, ns = [], []
    starts = []
    for n in range(1, N + 1):
        starts.append(len(ds))
        dv = [d for d in range(1, n + 1) if n % d == 0]
        ds += dv; ns += [n] * len(dv)
    ds, ns = np.array(ds, dtype=np.int64), np.array(ns, dtype=np.int64)
    es = ns // ds
    # yansıma: d ↦ n/d
    pos = {(int(n), int(d)): i for i, (n, d) in enumerate(zip(ns, ds))}
    refl = np.array([pos[(int(n), int(n // d))] for n, d in zip(ns, ds)])
    return {"d": ds, "n": ns, "e": es}, np.array(starts), refl


def seg_sum(v, starts):
    return np.add.reduceat(v, starts)


# ---- arama -----------------------------------------------------------------------------------------------
def search(N=60, boyut=5, gboyut=5):
    t0 = time.time()
    tau, sig = divisor_tables(10 * N * N + 10)
    extra = (tau, sig)
    consts = [("c", 1), ("c", 2)]

    kenv, kst, krefl = k_domain(N)
    fk = enumerate_terms([("v", "k"), ("v", "n")] + consts, boyut, kenv)
    denv, dst, drefl = d_domain(N)
    fd = enumerate_terms([("v", "d"), ("v", "n"), ("v", "e")] + consts, boyut, denv)
    nenv = {"n": np.arange(1, N + 1, dtype=np.int64)}
    g = enumerate_terms([("v", "n")] + consts, gboyut, nenv, uns=UN + ["sigma", "tau"], extra=extra)
    print(f"f(k,n): {len(fk)} · f(d,n,e): {len(fd)} · g(n): {len(g)} terim ({time.time() - t0:.1f} sn)")

    seqs = {}          # parmak izi → [(tür, terim, boyut)]
    def put(kind, t, vec):
        if (vec < 0).any():
            return
        seqs.setdefault(vec.tobytes(), []).append((kind, t, size(t)))

    def boring(v, starts):
        """Her n için f ya sabit ya da yalnızca uçlarda (ilk/son terim) farklı → toplam önemsiz."""
        ends = list(starts[1:]) + [len(v)]
        for a_, b_ in zip(starts, ends):
            seg = v[a_:b_]
            inner = seg[2:-2] if len(seg) > 4 else seg[:0]
            if len(inner) >= 2 and not (inner == inner[0]).all():
                return False
        return True

    def scaled(t, var=("k",)):
        """f = h·g(n), h + g(n), h + h gibi: toplamın doğrusallığından gelir (g toplama değişkenine bağlı değil)."""
        dep = lambda x: any(uses(x, v_) for v_ in var)
        if t[0] in ("*", "+", "-") and (not dep(t[1]) or not dep(t[2])):
            return True
        if t[0] == "+" and t[1] == t[2]:
            return True
        return False

    def only_in_gcd(t):
        """k yalnızca ebob(n, k) / ebob(k, n) içinde mi geçiyor? (Cesàro: Σ F(ebob(n,k)) = Σ_{d|n} φ(d)·F(n/d))"""
        if t[0] == "v": return t[1] != "k"
        if t[0] == "c": return True
        if t[0] == "gcd" and {t[1], t[2]} == {("v", "n"), ("v", "k")}: return True
        if t[0] in UN: return only_in_gcd(t[1])
        return only_in_gcd(t[1]) and only_in_gcd(t[2])

    def ops_of(t, acc):
        if t[0] in ("v", "c"): return acc
        acc.add(t[0]); ops_of(t[1], acc)
        if t[0] not in UN and t[0] not in ("sigma", "tau"): ops_of(t[2], acc)
        return acc

    def elementary(t):
        return ops_of(t, set()) <= {"+", "-", "min", "max"}

    kvals = {}
    for t, v in fk:
        if elementary(t):
            continue
        if not uses(t, "k") or boring(v, kst) or scaled(t, ("k",)) or (only_in_gcd(t) and t != ("gcd", ("v", "n"), ("v", "k")) and t != ("gcd", ("v", "k"), ("v", "n"))):
            continue
        kvals[v.tobytes()] = t
        put("Σk", t, seg_sum(v, kst))
    dvals = {}
    for t, v in fd:
        if elementary(t):
            continue
        if not (uses(t, "d") or uses(t, "e")) or boring(v, dst) or scaled(t, ("d", "e")):
            continue
        dvals[v.tobytes()] = t
        put("Σd", t, seg_sum(v, dst))
    for t, v in g:
        put("g", t, v)

    # yansıma kontrolü için: f'nin yansımış değerleri hangi f'ye eşit?
    kv = {id(t): v for t, v in fk}
    dv = {id(t): v for t, v in fd}

    def parts(t):
        if t[0] == "+":
            return parts(t[1]) + parts(t[2])
        return [t]

    def multiset_eq(va, vb, starts):
        ends = list(starts[1:]) + [len(va)]
        return all(np.array_equal(np.sort(va[x:y]), np.sort(vb[x:y])) for x, y in zip(starts, ends))

    def reflected(a, b):
        """Yeniden sıralama (her n için aynı değer kümesi) ya da toplamsal parçaların eşleşmesi → önemsiz."""
        if a[0] != b[0]:
            return False
        env_, st, vals = (kenv, kst, kv) if a[0] == "Σk" else (denv, dst, dv)
        va, vb = vals[id(a[1])], vals[id(b[1])]
        if multiset_eq(va, vb, st):
            return True
        pa, pb = parts(a[1]), parts(b[1])
        if len(pa) == len(pb) and len(pa) > 1:
            try:
                ea = [ev(x, env_) for x in pa]; eb = [ev(x, env_) for x in pb]
            except Exception:
                return False
            used = set()
            for x in ea:
                hit = next((j for j, y in enumerate(eb) if j not in used and multiset_eq(x, y, st)), None)
                if hit is None:
                    return False
                used.add(hit)
            return True
        return False

    rels = []
    for key, items in seqs.items():
        kinds = {it[0] for it in items}
        if kinds == {"g"} or len(items) < 2:
            continue
        vec = np.frombuffer(key, dtype=np.int64)
        if (vec == vec[0]).all() or np.array_equal(vec, np.arange(1, N + 1)):
            continue                      # sabit ya da n: içerik yok
        items.sort(key=lambda it: (it[2], {"g": 0, "Σd": 1, "Σk": 2}[it[0]]))
        # her türün en küçük temsilcisi
        best = {}
        for it in items:
            best.setdefault(it[0], it)
        reps = list(best.values())
        # Σk–Σk yansıma eşleşmelerini de aynı türden ikinci temsilciyle ara
        sums = [it for it in items if it[0] != "g"]
        if "g" in best:
            for s in [best.get("Σk"), best.get("Σd")]:
                if s: rels.append(("kapalı", s, best["g"]))
        if "Σk" in best and "Σd" in best:
            rels.append(("Σk=Σd", best["Σk"], best["Σd"]))
        # aynı türden farklı iki toplam (yansıma değilse)
        for kind in (("Σk", "Σd") if AYNI else ()):
            same = [it for it in sums if it[0] == kind]
            if len(same) >= 2 and "g" not in best:
                a = same[0]
                for b in same[1:6]:
                    if not reflected(a, b):
                        rels.append((kind + "=" + kind, a, b)); break
    print(f"{len(rels)} ilişki ({time.time() - t0:.1f} sn)")
    return rels, extra


def lean_side(it):
    kind, t, _ = it
    if kind == "Σk":
        return f"∑ k ∈ Finset.Icc 1 n, {show(t)}"
    if kind == "Σd":
        body = show(t).replace(" e)", " (n / d))").replace("(e ", "((n / d) ").replace(" e ", " (n / d) ")
        if body == "e": body = "(n / d)"
        return f"∑ d ∈ n.divisors, {body}"
    return show(t)


def text_side(it):
    kind, t, _ = it
    if kind == "Σk": return f"Σ_{{k≤n}} {show(t, False)}"
    if kind == "Σd": return f"Σ_{{d|n}} {show(t, False)}"
    return show(t, False)


def direct_value(it, n, extra):
    kind, t, _ = it
    if kind == "g":
        return int(ev(t, {"n": np.array([n], dtype=np.int64)}, extra)[0])
    if kind == "Σk":
        ks = np.arange(1, n + 1, dtype=np.int64)
        v = ev(t, {"k": ks, "n": np.full(n, n, dtype=np.int64)})
    else:
        ds = np.array([d for d in range(1, n + 1) if n % d == 0], dtype=np.int64)
        v = ev(t, {"d": ds, "n": np.full(len(ds), n, dtype=np.int64), "e": n // ds})
    if (v < 0).any():
        return None
    return int(v.sum())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--N", type=int, default=60)
    ap.add_argument("--boyut", type=int, default=5)
    ap.add_argument("--gboyut", type=int, default=5)
    ap.add_argument("--kontrol", type=int, default=1000, help="bulunan ilişkileri n ≤ bu değere kadar doğrudan sına")
    ap.add_argument("--en-fazla", type=int, default=60)
    ap.add_argument("--cikti", default=None)
    ap.add_argument("--ayni", action="store_true", help="aynı türden toplam eşitliklerini de listele")
    a = ap.parse_args()
    global AYNI
    AYNI = a.ayni
    rels, extra = search(a.N, a.boyut, a.gboyut)
    # tablolar büyük n için yeterli mi?
    tau, sig = divisor_tables(max(a.kontrol * 50, 10))
    extra = (tau, sig)
    pri = {"Σk=Σd": 0, "kapalı": 1, "Σk=Σk": 2, "Σd=Σd": 2}
    rels.sort(key=lambda r: (pri[r[0]], r[1][2] + r[2][2]))
    out = []
    for kind, x, y in rels:
        bad = None
        for n in list(range(a.N + 1, a.N + 40)) + list(range(a.N + 40, a.kontrol + 1, max(1, a.kontrol // 200))):
            vx, vy = direct_value(x, n, extra), direct_value(y, n, extra)
            if vx is None or vy is None or vx != vy:
                bad = n; break
        if bad:
            continue
        out.append(dict(tur=kind, metin=f"{text_side(x)} = {text_side(y)}",
                        lean=f"{lean_side(x)} = {lean_side(y)}", boyut=x[2] + y[2]))
        if len(out) >= a.en_fazla:
            break
    print(f"geniş sınamadan geçen: {len(out)}")
    for o in out:
        print(f"  [{o['tur']}] {o['metin']}")
    if a.cikti:
        cikti = guvenli_yol(a.cikti)
        os.makedirs(cikti, exist_ok=True)
        with open(guvenli_yol(os.path.join(cikti, "toplam.json")), "w") as f:
            json.dump(dict(motor=dict(tur="toplam", N=a.N, boyut=a.boyut, kontrol=a.kontrol), adaylar=out),
                      f, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
