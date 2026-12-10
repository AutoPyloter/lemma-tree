# Günlük keşif · 2026-12-10

İşlemler: `+ gcd %` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 22269363 ham eşit çift → **43 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, (y + z)) = gcd(x, (y + (z % x)))` | ❌ | taranmadı |
| 2 | `x % gcd(y, z) = (x + y) % gcd(y, z)` | ❌ | taranmadı |
| 3 | `gcd(x, y) = gcd(x, (y % (x + x)))` | ❌ | taranmadı |
| 4 | `gcd(x, y) = gcd(x, y) % (x + x)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
