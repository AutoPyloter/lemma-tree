"""Lean'i çalıştırma ve mesajlarını ayrıştırma yardımcıları."""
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


def prove_each(statements, tactics=DEFAULT_TACTICS, header="import Mathlib", extra=None):
    """Her ifadeyi sırayla taktiklerle dener. Dönen: {indeks: taktik}.
    `extra`: verilirse indeks → taktik üreten fonksiyon; en son deneme olarak kullanılır."""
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
