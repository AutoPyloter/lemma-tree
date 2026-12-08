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


def run_lean(name, text, timeout=7200):
    """Metni .lake/lemmatree-work/<name>.lean olarak yazar, Mathlib ortamında derler."""
    os.makedirs(WORK, exist_ok=True)
    path = os.path.join(WORK, f"{name}.lean")
    with open(path, "w", encoding="utf-8") as f:
        f.write(text)
    r = subprocess.run([lake(), "env", "lean", path], cwd=ROOT, capture_output=True,
                       text=True, timeout=timeout)
    return path, r.stdout + r.stderr


def error_lines(output, path):
    """Hata veren satır numaralarının kümesi."""
    base = re.escape(os.path.basename(path))
    return {int(m.group(1)) for m in re.finditer(rf"{base}:(\d+):\d+: error", output)}


def prove_each(statements, tactics=("omega", "ring", "grind"), header="import Mathlib"):
    """Her ifadeyi sırayla taktiklerle dener. Dönen: {indeks: taktik}."""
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
            lines.append(f"theorem aday_{i} {statements[i]} := by {tac}")
        path, out = run_lean(f"Kanit{k}", "\n".join(lines) + "\n")
        bad = error_lines(out, path)
        still = []
        for j, i in enumerate(todo):
            if first + j in bad:
                still.append(i)
            else:
                proved[i] = tac
        todo = still
    return proved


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
