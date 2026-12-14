#!/usr/bin/env python3
"""Sadelik (triviality) ölçümü: bir eşitlik "aynı basit şeyin iki kılığı" mı?

Her yan için, aynı sayısal değeri veren EN KISA terim aranır (5 düğüme kadar tüm terimler).
  * İki yan da daha kısa bir terimle yazılabiliyorsa eşitlik SADELEŞİR: içerik taşımaz.
    Örn. ebob(x+y, x·(y mod (x+y))) = ebob(x+y, y·(x mod (x+y)))  →  iki yan da ebob(x+y, x·y).
  * En az bir yan zaten en kısa haldeyse eşitlik içerik taşır.
    Örn. ebob(x, y·z) = ebob(x, y·(z mod x)): sol yan en kısa haliyle.

Sayısal karşılaştırma 0'lar dahil küçük ve büyük değerler üzerinde yapılır; bu bir kanıt değil,
bir eleme ölçütüdür.

  python3 scripts/sadelik.py            # kütüphanedeki sadeleşen lemmaları listele
"""
import itertools
import json
import os
import re
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "kesif"))
from kesif import eval_tree, parse_lean, ALL_OPS, UNARY_OPS  # noqa: E402

_ENV = None
_TABLE = None   # parmak izi → en küçük boyut


def _env():
    global _ENV
    if _ENV is None:
        rng = np.random.default_rng(2026)
        n = 600
        cols = {v: np.concatenate([rng.integers(0, 6, n // 3), rng.integers(0, 60, n // 3),
                                   rng.integers(0, 2000, n - 2 * (n // 3))]).astype(np.int64)
                for v in ("x", "y", "z", "w")}
        _ENV = cols
    return _ENV


def _fp(t):
    try:
        v = eval_tree(t, _env())
    except Exception:
        return None
    return v.tobytes()


def size(t):
    if t[0] in ("v", "c"): return 1
    if t[0] in UNARY_OPS: return 1 + size(t[1])
    return 1 + size(t[1]) + size(t[2])


def table():
    """5 düğüme kadar tüm terimlerin parmak izi → en küçük boyut."""
    global _TABLE
    if _TABLE is not None:
        return _TABLE
    atoms = [("v", v) for v in ("x", "y", "z")] + [("c", c) for c in (0, 1, 2)]
    by_size = {1: atoms}
    bins = [op for op in ALL_OPS if op not in UNARY_OPS]
    for s in (2, 3, 4, 5):
        out = []
        for u in UNARY_OPS:
            out += [(u, a, a) for a in by_size.get(s - 1, [])]
        for ls in range(1, s - 1):
            rs = s - 1 - ls
            for op in bins:
                for a in by_size.get(ls, []):
                    for b in by_size.get(rs, []):
                        out.append((op, a, b))
        by_size[s] = out
    tab = {}
    for s in sorted(by_size):
        for t in by_size[s]:
            f = _fp(t)
            if f is not None and f not in tab:
                tab[f] = s
    _TABLE = tab
    return tab


def min_size(side_str):
    """Yanın değerini veren en kısa terimin boyutu (5'ten büyükse 99)."""
    t = parse_lean(side_str) if isinstance(side_str, str) else side_str
    if t is None: return 99
    return table().get(_fp(t), 99)


def sadelesir(u, v):
    """İki yan da kendinden kısa bir terime eşitse True (eşitlik içerik taşımıyor)."""
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return False
    m = min_size(tu)
    return m < size(tu) and m < size(tv)


# ---- bağlam içinde sadeleştirme -------------------------------------------------------------
COMM = {"+", "*", "max", "min", "gcd", "lcm"}


def _show(t):
    if t[0] == "v": return t[1]
    if t[0] == "c": return str(t[1])
    if t[0] in UNARY_OPS: return f"{t[0]}({_show(t[1])})"
    return f"({t[0]} {_show(t[1])} {_show(t[2])})"


def norm(t):
    if t[0] in ("v", "c"): return t
    if t[0] in UNARY_OPS:
        a = norm(t[1]); return (t[0], a, a)
    a, b = norm(t[1]), norm(t[2])
    if t[0] in COMM and _show(b) < _show(a):
        a, b = b, a
    return (t[0], a, b)


def _vars(t, acc):
    if t[0] == "v": acc.add(t[1])
    elif t[0] != "c":
        _vars(t[1], acc)
        if t[0] not in UNARY_OPS: _vars(t[2], acc)
    return acc


def _small_terms(vs):
    atoms = [("v", v) for v in sorted(vs)] + [("c", c) for c in (0, 1, 2)]
    out = list(atoms)
    for op in ALL_OPS:
        if op in UNARY_OPS:
            out += [(op, a, a) for a in atoms]
        else:
            out += [(op, a, b) for a in atoms for b in atoms]
    return out


def _positions(t, path=()):
    yield path, t
    if t[0] in ("v", "c"): return
    yield from _positions(t[1], path + (1,))
    if t[0] not in UNARY_OPS:
        yield from _positions(t[2], path + (2,))


def _replace(t, path, new):
    if not path: return new
    k = path[0]
    if t[0] in UNARY_OPS:
        a = _replace(t[1], path[1:], new); return (t[0], a, a)
    lst = list(t); lst[k] = _replace(t[k], path[1:], new)
    return tuple(lst)


def _get(t, path):
    for k in path:
        t = t[k]
    return t


def reduce_in_context(t, small, allow_root=False):
    """YEREL sadeleştirme (açgözlü): bir alt terim, ancak HEMEN ÜSTÜNDEKİ ifadenin değeri değişmiyorsa
    daha kısa bir terimle değiştirilir. Örn. x·(y mod (x+y)) → x·y yereldir (önemsiz);
    ebob(x, y·(z mod x)) → ebob(x, y·z) ise ebob düzeyinde geçerlidir (lemmanın asıl içeriği), yapılmaz."""
    changed = True
    while changed:
        changed = False
        for path, sub in sorted(_positions(t), key=lambda ps: -size(ps[1])):
            ss = size(sub)
            if ss <= 1: continue
            if not path and not allow_root:
                continue                      # yanın tamamı değiştirilmez
            if len(path) <= 1:
                ppath, pf = path, _fp(sub)    # en dış işlemin argümanı (ya da yanın kendisi): tek başına eşit olmalı
            else:
                ppath = path[:-1]
                pf = _fp(_get(t, ppath))      # daha içeride: hemen üstteki ifade değişmemeli
            own = [q for _, q in _positions(sub) if q is not sub]   # kendi alt terimleri: max 1 t → t gibi
            for c in (own if not path else own + small):   # yanın tamamı yalnızca kendi alt terimine inebilir
                if size(c) >= ss: continue
                cand = _replace(t, path, c)
                if _fp(_get(cand, ppath)) == pf:
                    t = cand; changed = True; break
            if changed: break
    return t


def bos_esitlik(u, v):
    """Bağlam içinde sadeleşince iki yan (değişmelilik farkı dışında) aynı ifadeye iniyorsa True."""
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return False
    small = _small_terms(_vars(tu, set()) | _vars(tv, set()))
    return norm(reduce_in_context(tu, small)) == norm(reduce_in_context(tv, small))


def _subterms(t, acc):
    if t[0] in ("v", "c"):
        return acc
    acc.append(t)
    _subterms(t[1], acc)
    if t[0] not in UNARY_OPS:
        _subterms(t[2], acc)
    return acc


def _subst_term(t, old, new):
    if t == old:
        return new
    if t[0] in ("v", "c"):
        return t
    if t[0] in UNARY_OPS:
        a = _subst_term(t[1], old, new); return (t[0], a, a)
    return (t[0], _subst_term(t[1], old, new), _subst_term(t[2], old, new))


def ozel_durum(u, v):
    """Bir bileşik alt terim (örn. max x y) her yerde yeni bir değişkenle değiştirildiğinde eşitlik hâlâ
    doğruysa, aday yalnızca daha genel bir sonucun ÖZEL DURUMUDUR (keyfi yerine koyma) → True."""
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return False
    fresh = "w"
    for sub in set(_subterms(tu, []) + _subterms(tv, [])):
        if size(sub) < 3:
            continue
        a, b = _subst_term(tu, sub, ("v", fresh)), _subst_term(tv, sub, ("v", fresh))
        if a == tu and b == tv:
            continue
        if _ayni_deger(a, b):
            return True
    return False


def _ayni_deger(a, b, en_az=200):
    """İki terim ortak ortamda aynı değeri veriyor mu? Tablo sınırını (PHI_LIM) aşıp geçersiz (-1)
    çıkan noktalar karşılaştırmaya alınmaz; yeterince geçerli nokta yoksa False. (Eskiden bayt
    karşılaştırması yapılıyordu; `minFac (w * minFac m)` gibi büyük ara değerli taraflarda tek yanın
    sınırı aşması özel durumları gözden kaçırıyordu: LT-0227, LT-0230, LT-0232.)"""
    try:
        va, vb = eval_tree(a, _env()), eval_tree(b, _env())
    except Exception:
        return False
    ok = (va >= 0) & (vb >= 0)
    return int(ok.sum()) >= en_az and bool((va[ok] == vb[ok]).all())


def indirgenmis_anahtarlar(u, v):
    """Yerel sadeleştirmeden sonra eşitliğin (değişken/değişmelilik bağımsız) anahtarları."""
    import itertools as _it
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return set()
    small = _small_terms(_vars(tu, set()) | _vars(tv, set()))
    ru, rv = reduce_in_context(tu, small), reduce_in_context(tv, small)
    vs = sorted(_vars(ru, set()) | _vars(rv, set()))
    out = set()
    for perm in _it.permutations(vs):
        m = dict(zip(vs, perm))
        a, b = _show(norm(_rename(ru, m))), _show(norm(_rename(rv, m)))
        out.add(min(a + " = " + b, b + " = " + a))
    return out


def _rename(t, m):
    if t[0] == "v": return ("v", m.get(t[1], t[1]))
    if t[0] == "c": return t
    if t[0] in UNARY_OPS:
        a = _rename(t[1], m); return (t[0], a, a)
    return (t[0], _rename(t[1], m), _rename(t[2], m))


def uc_durum(u, v):
    """Eşitlik yalnızca 0/1 sınır davranışından mı ibaret? Değişkenler ≥ 2 iken iki yan (alt terimlerine ya da
    küçük terimlere sadeleştirilerek) aynı ifadeye iniyorsa True. Örn. max 1 (x + π x) = π x + max x 1."""
    global _ENV
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return False
    _env()
    small0 = _small_terms(_vars(tu, set()) | _vars(tv, set()))
    v0 = eval_tree(tu, _ENV)
    if (v0 == v0[0]).all():
        return True                                  # her yerde sabit: içerik yok
    rng2 = np.random.default_rng(78)
    env2 = {v_: rng2.integers(2, 3000, 300).astype(np.int64) for v_ in ("x", "y", "z", "w")}
    v2 = eval_tree(tu, env2)
    if (v2 == v2[0]).all():
        return True                                  # değişkenler ≥ 2 iken sabit: içerik yalnızca 0/1'de
    if norm(reduce_in_context(tu, small0, True)) == norm(reduce_in_context(tv, small0, True)):
        return False                                 # her değerde aynı biçimde sadeleşiyor: 0/1'e özgü değil
    saved = _ENV
    try:
        rng = np.random.default_rng(77)
        _ENV = {v_: np.concatenate([rng.integers(2, 8, 200), rng.integers(2, 80, 200),
                                    rng.integers(2, 3000, 200)]).astype(np.int64) for v_ in ("x", "y", "z", "w")}
        vals = eval_tree(tu, _ENV)
        if (vals == vals[0]).all():                 # ≥ 2 iken sabit: içerik yalnızca sınır değerlerinde
            return True
        small = _small_terms(_vars(tu, set()) | _vars(tv, set()))
        return norm(reduce_in_context(tu, small, True)) == norm(reduce_in_context(tv, small, True))
    finally:
        _ENV = saved


def _ops(t, acc):
    if t[0] in ("v", "c"):
        return acc
    acc.add(t[0])
    _ops(t[1], acc)
    if t[0] not in UNARY_OPS:
        _ops(t[2], acc)
    return acc


def bilinen_sinif(u, v):
    """Karar yöntemi zaten bilinen sınıflar (yeni aramada ele): yalnızca +, -, min, max (doğrusal; omega kanıtlar)
    ya da yalnızca + ve * (halka özdeşliği; ring kanıtlar)."""
    tu = parse_lean(u) if isinstance(u, str) else u
    tv = parse_lean(v) if isinstance(v, str) else v
    if tu is None or tv is None:
        return False
    ops = _ops(tu, set()) | _ops(tv, set())
    if ops <= {"+", "*"}:
        return True
    if ops <= {"+", "-", "max", "min"}:
        return True
    if "*" in ops and ops <= {"+", "-", "max", "min", "*"}:
        # çarpımlardan biri sabitle ise hâlâ doğrusaldır
        def lin(t):
            if t[0] in ("v", "c"): return True
            if t[0] == "*" and t[1][0] != "c" and t[2][0] != "c": return False
            return lin(t[1]) and lin(t[2])
        return lin(tu) and lin(tv)
    return False


def icerik_yok(u, v):
    """Tüm sadelik ölçütleri: aynı ifadeye iniyor, iki yan kısalıyor, keyfi özel durum, 0/1 uç durumu."""
    return onemsiz(u, v) or ozel_durum(u, v) or uc_durum(u, v)


def onemsiz(u, v):
    """Otomatik eklemede kullanılan birleşik ölçüt."""
    return bos_esitlik(u, v) or sadelesir(u, v)


def main():
    kat = json.load(open(os.path.join(ROOT, "docs", "katalog.json")))
    bad = []
    for d in kat:
        mm = re.match(r"^\(([a-z ]+) : Nat\) : (.*)$", d["ifade"].strip())
        if not mm or " = " not in mm.group(2):
            continue
        u, v = mm.group(2).split(" = ", 1)
        u, v = u.strip(), v.strip()
        b1, b2 = bos_esitlik(u, v), sadelesir(u, v)
        if b1 or b2:
            bad.append((d, "aynı ifadeye iniyor" if b1 else "iki yan da kısalıyor"))
    print(f"{len(kat)} lemmadan {len(bad)} tanesi önemsiz görünüyor:")
    for d, why in bad:
        print(f"  {d['id']}  [{d['yontem']}]  ({why})  {d['ifade']}")


if __name__ == "__main__":
    main()
