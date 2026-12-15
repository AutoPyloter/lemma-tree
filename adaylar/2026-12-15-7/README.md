# Günlük keşif · 2026-12-15-7

İşlemler: `gcd %` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 1878175859 ham eşit çift → **92 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x % (x % ((y % x) % y)) = (x % y) % (x % (y % x))` | ❌ | taranmadı |
| 2 | `x % (y % ((y % x) % y)) = (x % y) % (y % (y % x))` | ❌ | taranmadı |
| 3 | `x % (y % ((y % x) % y)) = (x % (y % (y % x))) % y` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-15-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
