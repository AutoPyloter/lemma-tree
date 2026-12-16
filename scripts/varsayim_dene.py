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


DENEME_KAYDI = os.path.join(lt.ROOT, "adaylar", "varsayim_denemeleri.json")


def _taktik_adi(i, metin, stmts):
    """Kanıtlayan taktiğin kısa adı (ölçüm için): v2 sıra numarası, v3/v4 fonksiyon adı ya da case_bash."""
    for k, t in enumerate(leanutil.DEFAULT_TACTICS):
        if metin == t:
            return f"v2-{k + 1}"
    for grup, fs in (("v3", leanutil.v3_tactics(stmts)), ("v4", leanutil.v4_tactics(stmts))):
        for f in fs:
            if metin == f(i):
                return f"{grup}-{f.__name__}"
    return "case_bash"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--en-fazla", type=int, default=120, help="denenecek en fazla varsayım")
    ap.add_argument("--tarama", type=int, default=12, help="Mathlib'de aranacak en fazla yeni kanıt")
    ap.add_argument("--grup", type=int, default=20, help="tek Lean dosyasındaki aday sayısı")
    ap.add_argument("--hepsi", action="store_true",
                    help="bu taktik sürümüyle daha önce denenmiş varsayımları da yeniden dene")
    ap.add_argument("--rapor", metavar="KLASOR", help="adaylar/ altına özet README.md yaz (ör. varsayim-2026-12-16)")
    a = ap.parse_args()

    files = sorted(glob.glob(os.path.join(lt.ROOT, "adaylar", "*", "adaylar.json")))
    data = {p: json.load(open(p, encoding="utf-8")) for p in files}
    # Kütüphanede zaten olan ifadeler açık varsayım sayılmaz (lt.py katalog ile aynı ölçüt)
    with open(os.path.join(lt.ROOT, "docs", "katalog.json"), encoding="utf-8") as f:
        lib_stmts = {" ".join((r.get("ifade") or "").rsplit(") :", 1)[-1].split()) for r in json.load(f)}
    by_stmt = {}
    for p, d in data.items():
        for c in d.get("adaylar", []):
            if not c.get("lean_kanit") and c.get("sayisal") == "100k-gecti" \
                    and " ".join(c["lean"].split()) not in lib_stmts:
                by_stmt.setdefault(c["lean"], []).append(c)
    kayit = {}
    if os.path.exists(DENEME_KAYDI):
        with open(DENEME_KAYDI, encoding="utf-8") as f:
            kayit = json.load(f).get("denenen", {})
    surum = leanutil.TAKTIK_SURUMU
    # Aynı taktiklerle zaten denenmiş varsayımı tekrar deneme: taktikler değişince (yeni sürüm) yeniden denenir
    bekleyen = [(lean, cs) for lean, cs in by_stmt.items() if a.hepsi or kayit.get(lean) != surum]
    todo = bekleyen[: a.en_fazla]
    print(f"açık varsayım: {len(by_stmt)} · bu sürümle ({surum}) denenmemiş: {len(bekleyen)} → denenen: {len(todo)}")
    stmts = [f"{kesif.binders(cs[0]['degiskenler'])}: {lean}" for lean, cs in todo]
    # Lean'in tek dosyada çökmemesi için küçük gruplar halinde dene
    proved, adlar = {}, {}
    for s0 in range(0, len(stmts), a.grup):
        idx = list(range(s0, min(s0 + a.grup, len(stmts))))
        alt = [stmts[i] for i in idx]
        tactics = list(leanutil.DEFAULT_TACTICS) + leanutil.v3_tactics(alt) + leanutil.v4_tactics(alt)
        cokenler = []
        sub = leanutil.prove_each(
            alt, tactics=tactics, cokenler=cokenler,
            extra=lambda j, idx=idx: leanutil.case_bash(
                todo[idx[j]][1][0]["degiskenler"],
                gcd="gcd" in todo[idx[j]][0] or "lcm" in todo[idx[j]][0]))
        for j, t in sub.items():
            proved[idx[j]] = t
            adlar[idx[j]] = _taktik_adi(j, t, alt)
        if cokenler:
            # Lean bazı taktiklerde çöktü: kanıtlanamayanlar bu sürümle "denendi" sayılmaz, sonraki turda yeniden denenir
            print(f"  ⚠ grup {s0 // a.grup + 1}: Lean {len(cokenler)} taktikte çöktü; kanıtlanamayanlar kaydedilmedi")
        for i in idx:
            if not cokenler or i - s0 in sub:
                kayit[todo[i][0]] = surum
        print(f"  grup {s0 // a.grup + 1}: {len(sub)}/{len(idx)} kanıtlandı", flush=True)
    print(f"Lean yeni kanıtladı: {len(proved)}")
    order = list(proved)[: a.tarama]
    found = dict(zip(order, leanutil.mathlib_search([stmts[i] for i in order]))) if order else {}
    satirlar = []
    for i, tac in proved.items():
        m = found.get(i, "taranmadı")
        m = "yok" if m is None else (m if m in ("?", "taranmadı") else f"var: {m}")
        for c in todo[i][1]:
            c["lean_kanit"] = tac
            c["mathlib"] = m
        print(f"  ✅ {todo[i][0]}   [{adlar[i]} · Mathlib: {m}]")
        satirlar.append(f"| `{todo[i][0]}` | {adlar[i]} | {m} |")
    for p, d in data.items():
        with open(p, "w", encoding="utf-8") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)
    with open(DENEME_KAYDI, "w", encoding="utf-8") as f:
        json.dump({"aciklama": "Her açık varsayımın en son hangi taktik sürümüyle denendiği "
                   "(scripts/varsayim_dene.py yazar).", "denenen": dict(sorted(kayit.items()))},
                  f, ensure_ascii=False, indent=1)
    if a.rapor:
        say = {}
        for ad in adlar.values():
            say[ad] = say.get(ad, 0) + 1
        klasor = kesif.guvenli_yol(os.path.join(lt.ROOT, "adaylar", kesif.guvenli_ad(a.rapor)))
        os.makedirs(klasor, exist_ok=True)
        md = [f"# Varsayım denemesi · {a.rapor}", "",
              f"Taktik sürümü `{surum}` · {len(by_stmt)} açık varsayım · {len(todo)} denendi · "
              f"**{len(proved)} kanıtlandı** · {len(bekleyen) - len(todo)} sonraki turlara kaldı", "",
              "Kanıtlayan taktikler: " + (", ".join(f"{k} {v}" for k, v in sorted(say.items())) or "(yok)"), ""]
        if satirlar:
            md += ["| Özdeşlik | Taktik | Mathlib |", "|---|---|---|"] + satirlar + [""]
        with open(kesif.guvenli_yol(os.path.join(klasor, "README.md"), klasor), "w", encoding="utf-8") as f:
            f.write("\n".join(md))


if __name__ == "__main__":
    main()
