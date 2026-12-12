# Günlük keşif · 2026-12-12-8

İşlemler: `* gcd` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 2374658949 ham eşit çift → **16 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd((x * x), (y * gcd(x, z))) = gcd((y * z), (x * gcd(x, y)))` | ❌ | taranmadı |
| 2 | `gcd((x * y), (z * gcd(x, y))) = gcd((x * z), (y * gcd(x, z)))` | ❌ | taranmadı |
| 3 | `gcd((x * x), (y * y)) = gcd((x * x), (y * gcd(x, y)))` | ❌ | taranmadı |
| 4 | `gcd(x, (y * y)) = gcd(x, (y * gcd(y, (x * z))))` | ❌ | taranmadı |
| 5 | `gcd(x, (y * z)) = gcd(x, (y * gcd(z, (x * x))))` | ❌ | taranmadı |
| 6 | `gcd(x, (y * z)) = gcd(x, (y * gcd(z, (x * y))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-12-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
