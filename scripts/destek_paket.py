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
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "kesif"))
from guvenli import guvenli_ad, guvenli_yol  # noqa: E402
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


def _aday_dosyasi(key):
    """adaylar/<key>/adaylar.json; paketten gelen anahtar depo dışına çıkamaz."""
    taban = os.path.join(ROOT, "adaylar")
    klasor = guvenli_yol(os.path.join(taban, guvenli_ad(key)), taban)
    return klasor, guvenli_yol(os.path.join(klasor, "adaylar.json"), taban)


def uygula(path):
    # Paket ya çalışma klasöründe ya da geçici klasörde (colab_destek.sh çıktısı /tmp'ye yazılır) olmalı
    taban = tempfile.gettempdir() if os.path.realpath(path).startswith(
        os.path.realpath(tempfile.gettempdir()) + os.sep) else os.getcwd()
    with open(guvenli_yol(path, taban), encoding="utf-8") as f:
        paket = json.load(f)
    for key, d in paket["yeni"].items():
        klasor, hedef = _aday_dosyasi(key)
        os.makedirs(klasor, exist_ok=True)
        with open(hedef, "w", encoding="utf-8") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)
    etkilenen = set(paket["yeni"])
    for g in paket["guncelle"]:
        _, p = _aday_dosyasi(g["key"])
        with open(p, encoding="utf-8") as f:
            d = json.load(f)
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
