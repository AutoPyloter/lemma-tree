#!/usr/bin/env python3
"""
Colab gibi depoya push yetkisi olmayan bir makinedeki sonuçları küçük bir paketle taşır.

  (Colab'da)  python scripts/destek_paket.py olustur > paket.json
  (depoda)    python scripts/destek_paket.py uygula paket.json

`olustur`: adaylar/*/adaylar.json dosyalarını git HEAD ile karşılaştırır; yeni oturumların
tamamını ve var olan oturumlarda değişen aday alanlarını (lean_kanit, mathlib) çıkarır.
`uygula`: paketi yazar, raporları (`gunluk.py --rapor`) ve kataloğu yeniden üretir.
"""
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
ALANLAR = ("lean_kanit", "mathlib", "sayisal")


def olustur():
    import glob
    paket = {"yeni": {}, "guncelle": []}
    for p in sorted(glob.glob(os.path.join(ROOT, "adaylar", "*", "adaylar.json"))):
        rel = os.path.relpath(p, ROOT)
        key = os.path.basename(os.path.dirname(p))
        cur = json.load(open(p, encoding="utf-8"))
        r = subprocess.run(["git", "show", f"HEAD:{rel}"], cwd=ROOT, capture_output=True, text=True)
        if r.returncode != 0:
            paket["yeni"][key] = cur
            continue
        old = {c["no"]: c for c in json.loads(r.stdout)["adaylar"]}
        for c in cur["adaylar"]:
            o = old.get(c["no"], {})
            d = {k: c.get(k) for k in ALANLAR if c.get(k) != o.get(k)}
            if d:
                paket["guncelle"].append({"key": key, "no": c["no"], **d})
    json.dump(paket, sys.stdout, ensure_ascii=False, separators=(",", ":"))


def uygula(path):
    paket = json.load(open(path, encoding="utf-8"))
    for key, d in paket["yeni"].items():
        os.makedirs(os.path.join(ROOT, "adaylar", key), exist_ok=True)
        with open(os.path.join(ROOT, "adaylar", key, "adaylar.json"), "w", encoding="utf-8") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)
    etkilenen = set(paket["yeni"])
    for g in paket["guncelle"]:
        p = os.path.join(ROOT, "adaylar", g["key"], "adaylar.json")
        d = json.load(open(p, encoding="utf-8"))
        for c in d["adaylar"]:
            if c["no"] == g["no"]:
                c.update({k: v for k, v in g.items() if k in ALANLAR})
        with open(p, "w", encoding="utf-8") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)
        etkilenen.add(g["key"])
    for key in sorted(etkilenen):
        subprocess.run([sys.executable, os.path.join(HERE, "gunluk.py"), "--rapor", key],
                       cwd=ROOT, check=True, capture_output=True)
    subprocess.run([sys.executable, os.path.join(HERE, "lt.py"), "katalog"], cwd=ROOT, check=True)
    print(f"Uygulandı: {len(paket['yeni'])} yeni oturum, {len(paket['guncelle'])} aday güncellemesi.")


if __name__ == "__main__":
    if len(sys.argv) >= 2 and sys.argv[1] == "olustur":
        olustur()
    elif len(sys.argv) >= 3 and sys.argv[1] == "uygula":
        uygula(sys.argv[2])
    else:
        sys.exit(__doc__)
