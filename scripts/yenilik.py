#!/usr/bin/env python3
"""
Yenilik kontrolü: verilen lemma dosyalarının ifadesini Mathlib'de `exact?` ile arar.

  python scripts/yenilik.py LemmaTree/Nat/TSub/LT0017.lean ...
  python scripts/yenilik.py --degisen origin/main     # PR'da değişen lemmalar

Bir ifade Mathlib'de tek bir lemmayla kapanıyorsa ve dosyanın üst bilgisinde
`mathlib: none` yazıyorsa kontrol BAŞARISIZ olur (KURALLAR.md, Kural 4).
"""
import argparse
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "kesif"))
import lt  # noqa: E402
from guvenli import guvenli_yol  # noqa: E402
import leanutil  # noqa: E402


def changed(base):
    # Dal adı git seçeneği gibi yorumlanmasın: yalnızca güvenli karakterler, '-' ile başlamaz
    if not re.match(r"^[A-Za-z0-9][A-Za-z0-9._/-]{0,200}$", base) or ".." in base:
        raise SystemExit(f"Geçersiz dal adı: {base!r}")
    r = subprocess.run(["git", "diff", "--name-only", "--diff-filter=AM", f"{base}...HEAD"],
                       cwd=lt.ROOT, capture_output=True, text=True, check=True)
    return [p for p in r.stdout.split() if p.startswith(lt.LIB + "/") and p.endswith(".lean")]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dosyalar", nargs="*")
    ap.add_argument("--degisen", help="bu git dalına göre değişen lemma dosyalarını tara")
    a = ap.parse_args()
    files = a.dosyalar or (changed(a.degisen) if a.degisen else [])
    if not files:
        print("Taranacak yeni/değişen lemma yok.")
        return
    entries = []
    for p in files:
        with open(guvenli_yol(os.path.join(lt.ROOT, p), lt.ROOT), encoding="utf-8") as f:
            src = f.read()
        meta = lt.parse_meta(src) or {}
        _, public, _ = lt.parse_decls(src)
        st = lt.statement_of(src, public[0]) if public else None
        if st:
            entries.append((p, meta, st))
    results = leanutil.mathlib_search([e[2] for e in entries])
    fail = False
    report = ["## Yenilik kontrolü (Mathlib `exact?`)", "", "| Dosya | Sonuç |", "|---|---|"]
    for (p, meta, st), hit in zip(entries, results):
        if hit is None:
            report.append(f"| `{p}` | ✅ Mathlib'de tek lemma olarak bulunamadı |")
        elif hit == "?":
            report.append(f"| `{p}` | ⚠️ Sonuç ayrıştırılamadı, elle bakın |")
        else:
            ack = str(meta.get("mathlib", "none")).lower() != "none"
            report.append(f"| `{p}` | {'ℹ️' if ack else '❌'} Mathlib'de var: `{hit}` |")
            fail |= not ack
    txt = "\n".join(report)
    print(txt)
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as f:
            f.write(txt + "\n")
    if fail:
        print("\nMathlib'de zaten bulunan bir ifade `mathlib: none` ile eklenemez. KURALLAR.md Kural 4.")
        sys.exit(1)


if __name__ == "__main__":
    main()
