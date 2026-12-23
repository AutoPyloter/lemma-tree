# Günlük keşif · 2026-12-23-8

İşlemler: `- lcm % minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 251801460 ham eşit çift → **201 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((x % (y % minFac(0)))) = minFac((lcm(x, minFac(y)) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-23-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
