#!/usr/bin/env python3
"""
Açık varsayımları toplu olarak yeniden kanıtlamaya çalışır (ağır iş; Colab gibi güçlü bir
makinede çalıştırılması önerilir).

  python scripts/varsayim_dene.py                # tüm açık varsayımlar
  python scripts/varsayim_dene.py --en-fazla 80 --tarama 15

Lean'in kanıtladığı her varsayım için ilgili adaylar/*/adaylar.json kaydına `lean_kanit`
yazılır ve (en fazla --tarama tanesi) Mathlib'de aranır. Kayıtlar güncellenince
`python scripts/lt.py katalog` varsayımlar listesini ve istatistikleri yeniler.
"""
import argparse
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "kesif"))
import kesif  # noqa: E402
import leanutil  # noqa: E402
import lt  # noqa: E402


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--en-fazla", type=int, default=120, help="denenecek en fazla varsayım")
    ap.add_argument("--tarama", type=int, default=12, help="Mathlib'de aranacak en fazla yeni kanıt")
    a = ap.parse_args()

    files = sorted(glob.glob(os.path.join(lt.ROOT, "adaylar", "*", "adaylar.json")))
    data = {p: json.load(open(p, encoding="utf-8")) for p in files}
    by_stmt = {}
    for p, d in data.items():
        for c in d.get("adaylar", []):
            if not c.get("lean_kanit") and c.get("sayisal") == "100k-gecti":
                by_stmt.setdefault(c["lean"], []).append(c)
    todo = list(by_stmt.items())[: a.en_fazla]
    print(f"açık varsayım: {len(by_stmt)} → denenen: {len(todo)}")
    if not todo:
        return
    stmts = [f"{kesif.binders(cs[0]['degiskenler'])}: {lean}" for lean, cs in todo]
    proved = leanutil.prove_each(
        stmts, extra=lambda i: leanutil.case_bash(todo[i][1][0]["degiskenler"],
                                                  gcd="gcd" in todo[i][0] or "lcm" in todo[i][0]))
    print(f"Lean yeni kanıtladı: {len(proved)}")
    order = list(proved)[: a.tarama]
    found = dict(zip(order, leanutil.mathlib_search([stmts[i] for i in order]))) if order else {}
    for i, tac in proved.items():
        m = found.get(i, "taranmadı")
        m = "yok" if m is None else (m if m in ("?", "taranmadı") else f"var: {m}")
        for c in todo[i][1]:
            c["lean_kanit"] = tac
            c["mathlib"] = m
        print(f"  ✅ {todo[i][0]}   [Mathlib: {m}]")
    for p, d in data.items():
        with open(p, "w", encoding="utf-8") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
