"""Lean'i çalıştırma ve mesajlarını ayrıştırma yardımcıları."""
import itertools
import os
import re
import shutil
import subprocess

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORK = os.path.join(ROOT, ".lake", "lemmatree-work")


def lake():
    exe = shutil.which("lake") or os.path.expanduser("~/.elan/bin/lake")
    if not os.path.exists(exe):
        raise SystemExit("`lake` bulunamadı. Lean'i elan ile kurun: https://lean-lang.org/install")
    return exe


def run_lean(name, text, timeout=7200, with_rc=False):
    """Metni .lake/lemmatree-work/<name>.lean olarak yazar, Mathlib ortamında derler."""
    os.makedirs(WORK, exist_ok=True)
    path = os.path.join(WORK, f"{name}_{os.getpid()}.lean")   # paralel oturumlar çakışmasın
    with open(path, "w", encoding="utf-8") as f:
        f.write(text)
    try:
        r = subprocess.run([lake(), "env", "lean", path], cwd=ROOT, capture_output=True,
                           text=True, timeout=timeout)
        out, rc = r.stdout + r.stderr, r.returncode
    except subprocess.TimeoutExpired:
        out, rc = "", -1
    return (path, out, rc) if with_rc else (path, out)


def error_lines(output, path):
    """Hata veren satır numaralarının kümesi."""
    base = re.escape(os.path.basename(path))
    return {int(m.group(1)) for m in re.finditer(rf"{base}:(\d+):\d+: error", output)}


def case_bash(vs, gcd=False):
    """Doğrusal olmayan (çarpım + kesik çıkarma + min/max) ifadeler için kaba kuvvet taktiği:
    her değişkende 0 / pozitif ayrımı, min/max açılımı, sonra omega ya da çarpım ipuçlu nlinarith."""
    if not vs:
        return "(simp_all [min_def, max_def] <;> (try split_ifs) <;> omega)"
    split = " <;> ".join(f"rcases Nat.eq_zero_or_pos {v} with rfl | h{v}" for v in vs)
    if gcd:
        return (f"({split} <;> simp_all [min_def, max_def, Nat.gcd_comm, Nat.gcd_mul_left, "
                f"Nat.gcd_mul_right] <;> (try split_ifs) <;> (first | omega | (simp_all) | "
                f"(apply Nat.gcd_pos_of_pos_left; omega) | grind))")
    hints = ", ".join(f"Nat.mul_le_mul_left {a} (Nat.zero_le {b})" for a in vs for b in vs)
    return (f"({split} <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> "
            f"(first | omega | nlinarith [{hints}]))")


DEFAULT_TACTICS = ("omega", "ring", "grind",
                   "(simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))",
                   "(simp [Nat.gcd_comm, Nat.gcd_left_comm, Nat.gcd_assoc, Nat.gcd_mul_left, "
                   "Nat.gcd_mul_right, Nat.gcd_add_self_right, Nat.gcd_add_self_left, Nat.gcd_self_add_right, "
                   "Nat.gcd_self_add_left, Nat.gcd_add_mul_right_right, Nat.gcd_mul_left_left, "
                   "Nat.gcd_mul_right_left]; done)",
                   # EBOB + min/max şablonu: dalları aç, EBOB'un 0/1 durumlarını sadeleştir, omega
                   "(simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, "
                   "Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)",
                   # EBOK ve mod: temel sadeleştirme lemmalarıyla dene
                   "(simp [Nat.lcm_comm, Nat.lcm_assoc, Nat.lcm_self, Nat.lcm_zero_left, Nat.lcm_zero_right, "
                   "Nat.lcm_one_left, Nat.lcm_one_right, Nat.mod_self, Nat.mod_mod_self, Nat.add_mod, "
                   "Nat.mul_mod, Nat.mod_mod_of_dvd]; done)")


# ---- Kanıt motoru v3 (9 Aralık 2026) ---------------------------------------------------
# Elle yazılan kanıtlarda tekrar eden kalıplar, `grind`e ipucu lemması olarak verilir.
# Ölçüm: elle kanıtlanmış 38 lemmanın v2 ile 0'ını, v3 ile 14'ünü otomatik kanıtlar.
# (Not: `Nat.mod_zero` ve `Nat.mod_one` grind deseni üretemediği için listede yok.)
V3_HINTS = ("Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, "
            "Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, "
            "Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, "
            "Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, "
            "Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, "
            "Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, "
            "Nat.totient_eq_one_iff, Nat.totient_two")


def _binders(stmt):
    m = re.match(r"^\(([a-z ]+) : Nat\)", stmt)
    return m.group(1).split() if m else []


def _mod_divisors(stmt):
    """İfadedeki `a % b` terimlerinin (sabit olmayan) bölenleri, en çok 3 tane."""
    import sys as _s
    _s.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "kesif"))
    from kesif import parse_lean, UNARY_OPS, LEAN_NAME
    names = {"max": "max", "min": "min", "gcd": "Nat.gcd", "lcm": "Nat.lcm"}

    def show(t):
        if t[0] == "v": return t[1]
        if t[0] == "c": return str(t[1])
        if t[0] in UNARY_OPS: return f"({LEAN_NAME[t[0]]} {show(t[1])})"
        if t[0] in ("+", "-", "*", "%"): return f"({show(t[1])} {t[0]} {show(t[2])})"
        return f"({names[t[0]]} {show(t[1])} {show(t[2])})"

    def walk(t, acc):
        if t[0] in ("v", "c"): return
        if t[0] == "%" and t[2][0] != "c": acc.append(show(t[2]))
        walk(t[1], acc)
        if t[0] not in UNARY_OPS: walk(t[2], acc)

    body = re.sub(r"^\([a-z ]+ : Nat\) : ", "", stmt)
    if " = " not in body:
        return []
    acc = []
    for side in body.split(" = ", 1):
        t = parse_lean(side.strip())
        if t: walk(t, acc)
    return list(dict.fromkeys(acc))[:3]


def v3_tactics(statements):
    """İfadelere özel v3 taktikleri (indeks → taktik metni üreten fonksiyonlar)."""
    H = V3_HINTS
    vs = [_binders(s) for s in statements]

    def g_all(i):
        return f"grind [{H}]"

    def split_g(i):
        if not vs[i]: return g_all(i)
        pre = " <;> ".join(f"rcases Nat.eq_zero_or_pos {v} with h{v} | h{v}" for v in vs[i])
        return f"({pre}) <;> (try simp_all) <;> grind [{H}]"

    def minmax(i):
        return f"(simp only [min_def, max_def] <;> split_ifs <;> grind [{H}])"

    def lt_split(i):
        pairs = list(itertools.combinations(vs[i], 2))
        if not pairs: return g_all(i)
        pre = " <;> ".join(f"rcases Nat.lt_or_ge {a} {b} with h{a}{b} | h{a}{b}" for a, b in pairs)
        return f"({pre}) <;> grind [{H}]"

    def divsplit(i):
        ds = _mod_divisors(statements[i])
        if not ds: return g_all(i)
        pre = " <;> ".join(f"rcases Nat.eq_zero_or_pos {d} with hd{k} | hd{k}" for k, d in enumerate(ds))
        facts = "".join(f" <;> (try have := Nat.mod_lt {a} hd{k})" for k, _ in enumerate(ds) for a in vs[i])
        return f"({pre}) <;> (try simp_all){facts} <;> grind [{H}]"

    def prime(i):
        # Asal işlemler (minFac, primeCounting) için ayrı ipucu seti: geçersiz bir ipucu yalnızca bu taktiği bozar
        if "minFac" not in statements[i] and "primeCounting" not in statements[i]:
            return "fail"
        P = ("Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, "
             "Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, "
             "Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left")
        pre = " <;> ".join(f"rcases Nat.lt_or_ge {v} 2 with h{v} | h{v}" for v in vs[i])
        return f"(first | grind [{P}] | (({pre}) <;> grind [{P}]))" if vs[i] \
            else f"grind [{P}]"

    return [g_all, split_g, minmax, lt_split, divsplit, prime]


# ---- Kanıt motoru v4 (16 Aralık 2026): açık varsayımlar için ek taktik paketleri ----------
# Yalnızca scripts/varsayim_dene.py kullanır; ölçülüp işe yaradıkça günlük keşif ve türetmeye alınır.
# Sürüm değişince varsayim_dene.py daha önce denenmiş varsayımları da yeniden dener.
TAKTIK_SURUMU = "v4-2026-12-16"

V4_EBOB = ("Nat.gcd_le_left, Nat.gcd_le_right, Nat.mod_lt, Nat.mod_le, Nat.gcd_dvd_left, Nat.gcd_dvd_right, "
           "Nat.dvd_gcd, Nat.le_of_dvd, Nat.gcd_zero_left, Nat.gcd_zero_right, Nat.dvd_mul_right, "
           "Nat.dvd_mul_left, Nat.mod_eq_of_lt")


def v4_tactics(statements):
    """Açık varsayımların en kalabalık iki sınıfı için taktikler (indeks → taktik metni üreten fonksiyonlar):
    çıkarma + çarpma (`Nat.mul_sub` ile dağıtıp halka normal biçimi) ve EBOB/mod + min/max
    (her değişkende 0 / pozitif ayrımı, sonra `gcd ≤`, `% <` ipuçlarıyla grind)."""
    vs = [_binders(s) for s in statements]

    def sub_mul(i):
        # x * (y * z - y) = y * (x * z - x) gibi: çarpımı kesik çıkarmanın içine dağıt, iki yanı normalleştir
        return ("((try simp only [Nat.mul_sub, Nat.sub_mul, Nat.mul_one, Nat.one_mul, min_def, max_def]) <;> "
                "(try split_ifs) <;> (try ring_nf) <;> (first | rfl | omega | nlinarith))")

    def sub_mul_split(i):
        if not vs[i]: return sub_mul(i)
        split = " <;> ".join(f"rcases Nat.eq_zero_or_pos {v} with rfl | h{v}" for v in vs[i])
        hints = ", ".join(f"Nat.mul_le_mul_left {a} (Nat.zero_le {b})" for a in vs[i] for b in vs[i])
        return (f"({split} <;> (try simp_all [Nat.mul_sub, Nat.sub_mul, min_def, max_def]) <;> (try split_ifs) <;> "
                f"(try ring_nf) <;> (first | rfl | omega | nlinarith [{hints}]))")

    def ebob(i):
        if "gcd" not in statements[i] and "%" not in statements[i]:
            return "fail"
        pre = " <;> ".join(f"rcases Nat.eq_zero_or_pos {v} with rfl | h{v}" for v in vs[i])
        pre = f"({pre}) <;> " if vs[i] else ""
        return (f"({pre}(try simp_all) <;> (try simp only [min_def, max_def]) <;> (try split_ifs) <;> "
                f"(first | omega | grind [{V4_EBOB}] | "
                f"(apply Nat.dvd_antisymm <;> simp [Nat.dvd_gcd_iff, Nat.gcd_dvd_left, Nat.gcd_dvd_right, "
                f"Nat.dvd_mul_right, Nat.dvd_mul_left])))")

    return [sub_mul, sub_mul_split, ebob]


def prove_each(statements, tactics=None, header="import Mathlib", extra=None, cokenler=None):
    """Her ifadeyi sırayla taktiklerle dener. Dönen: {indeks: taktik}.
    `tactics` verilmezse: v2 taktikleri + v3 taktikleri. `extra`: en son deneme.
    `cokenler` bir liste verilirse, Lean'in dosyanın tamamında çöktüğü taktiklerin sırası eklenir."""
    if tactics is None:
        tactics = list(DEFAULT_TACTICS) + v3_tactics(statements)
    tactics = list(tactics) + ([extra] if extra else [])
    proved = {}
    todo = list(range(len(statements)))
    for k, tac in enumerate(tactics):
        if not todo:
            break
        lines = header.splitlines() + ["set_option maxHeartbeats 400000", ""]
        first = len(lines) + 1          # ilk teoremin satır numarası (1'den sayılır)
        for j, i in enumerate(todo):
            # her teorem TEK satırda olmalı: satır numarası → teorem eşlemesi buna dayanır
            assert "\n" not in statements[i]
            t = tac(i) if callable(tac) else tac
            lines.append(f"theorem aday_{i} {statements[i]} := by {t}")
        path, out, rc = run_lean(f"Kanit{k}", "\n".join(lines) + "\n", with_rc=True)
        bad = error_lines(out, path)
        if rc != 0 and not bad:
            # Lean dosyanın tamamında çöktü (bellek, zaman aşımı...): hiçbir şeyi kanıtlanmış sayma
            if cokenler is not None:
                cokenler.append(k)
            continue
        still = []
        for j, i in enumerate(todo):
            if first + j in bad:
                still.append(i)
            else:
                proved[i] = tac(i) if callable(tac) else tac
        todo = still
    return verify(statements, proved, header)


def verify(statements, proved, header="import Mathlib"):
    """Son güvenlik: kanıtlanan her ifadeyi kendi taktiğiyle tek dosyada yeniden derler.
    Dosya hatasız (çıkış kodu 0) derlenene kadar hata verenleri çıkarır."""
    proved = dict(proved)
    for _ in range(5):
        if not proved:
            return proved
        keys = list(proved)
        lines = header.splitlines() + ["set_option maxHeartbeats 400000", ""]
        first = len(lines) + 1
        lines += [f"theorem aday_{i} {statements[i]} := by {proved[i]}" for i in keys]
        path, out, rc = run_lean("Dogrulama", "\n".join(lines) + "\n", with_rc=True)
        bad = error_lines(out, path)
        if rc == 0 and not bad:
            return proved
        if not bad:
            return {}          # çöktü ve neden bilinmiyor: güvenli taraf
        for j, i in enumerate(keys):
            if first + j in bad:
                del proved[i]
    return {}


def mathlib_search(statements):
    """Her ifade için Mathlib'de `exact?` araması. Dönen liste: öneri metni ya da None.
    Arama yavaştır (ifade başına ~1 dk); az sayıda ifadeyle çağırın."""
    if not statements:
        return []
    lines = ["import Mathlib", "set_option maxHeartbeats 400000", ""]
    lines += [f"example {s} := by exact?" for s in statements]
    _, out = run_lean("Yenilik", "\n".join(lines) + "\n")
    msgs = re.findall(r"Try this:\s*\n?\s*(?:\[apply\]\s*)?(.*)|(could not close the goal)", out)
    if len(msgs) != len(statements):
        return ["?"] * len(statements)
    return [None if fail else hit.strip() for hit, fail in msgs]
