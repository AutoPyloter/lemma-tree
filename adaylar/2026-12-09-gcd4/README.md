# Günlük keşif · 2026-12-09-gcd4

İşlemler: `min * gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 440270979 ham eşit çift → **54 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(1, gcd(x, min(y, z))) = min(1, gcd(x, (y * z)))` | ✅ EBOB şablonu | taranmadı |
| 2 | `min(x, min(y, gcd(x, y))) = min((x * y), gcd(x, y))` | ❌ | taranmadı |
| 3 | `min(x, gcd(x, y)) = gcd(x, min(x, gcd(x, y)))` | ✅ grind | yok |
| 4 | `min(x, gcd(x, y)) = gcd(x, min(y, (x * y)))` | ❌ | taranmadı |
| 5 | `min(x, gcd(x, y)) = min((x * x), gcd(x, y))` | ❌ | taranmadı |
| 6 | `min(x, gcd(x, y)) = gcd(x, y) * min(x, 1)` | ❌ | taranmadı |
| 7 | `x * gcd(x, y) = x * min(x, gcd(x, y))` | ❌ | taranmadı |
| 8 | `min(x, min(y, 1)) = min(x, 1) * min(y, 1)` | ✅ min/max açılımı | yok |
| 9 | `min(1, gcd(x, y)) = gcd(x, min(1, gcd(x, y)))` | ✅ EBOB şablonu | taranmadı |
| 10 | `min(1, gcd(x, y)) = min(1, gcd(x, (y * y)))` | ✅ EBOB şablonu | taranmadı |
| 11 | `min(1, gcd(x, y)) = min(1, gcd(x, min(y, 1)))` | ✅ EBOB şablonu | taranmadı |
| 12 | `min(1, gcd(x, y)) = gcd(min(x, 1), min(y, 1))` | ✅ durum ayrımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gcd4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
