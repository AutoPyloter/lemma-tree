"""Yol ve ad doğrulama yardımcıları (numpy gerektirmez; kesif.py, scripts/* kullanır)."""
import os
import re

DEPO_KOKU = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
_GUVENLI_AD = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{0,80}$")


def guvenli_yol(yol, taban=None):
    """Yolu çözer ve deponun (ya da verilen tabanın) içinde kaldığını doğrular; dışarıyı gösteren
    (`..`, mutlak yol, sembolik bağ) her yolu reddeder. Komut satırından gelen çıktı yolları için."""
    taban = os.path.realpath(taban or DEPO_KOKU)
    p = os.path.realpath(yol)
    if p != taban and not p.startswith(taban + os.sep):
        raise SystemExit(f"Güvenli olmayan yol (depo dışına çıkıyor): {yol}")
    return p


def guvenli_ad(ad):
    """Klasör/dosya adı olarak kullanılacak tek bir parça (oturum anahtarı gibi): harf, rakam, . _ -,
    `..` içermez."""
    if not isinstance(ad, str) or not _GUVENLI_AD.match(ad) or ".." in ad:
        raise SystemExit(f"Geçersiz ad: {ad!r}")
    return ad
