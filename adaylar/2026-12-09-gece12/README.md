# Günlük keşif · 2026-12-09-gece12

İşlemler: `max * gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 188147763 ham eşit çift → **45 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, max(y, (x * y))) = max((x * y), gcd(x, y))` | ✅ durum ayrımı | yok |
| 2 | `max(x, gcd(x, y)) = gcd(x, max(y, (x * y)))` | ✅ min/max açılımı | taranmadı |
| 3 | `x * gcd(x, y) = max(x, (x * gcd(x, y)))` | ✅ durum ayrımı | yok |
| 4 | `x * gcd(x, y) = x * gcd(y, max(x, 1))` | ✅ min/max açılımı | taranmadı |
| 5 | `x * (x * x) = max(x, (x * (x * x)))` | ✅ durum ayrımı | yok |
| 6 | `max(1, (x * x)) = max(x, 1) * max(x, 1)` | ✅ min/max açılımı | yok |
| 7 | `max(x, (x * y)) = x * max(y, 1)` | ✅ min/max açılımı | yok |
| 8 | `x * x = x * max(x, gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 9 | `max(x, y) = gcd(max(x, y), (x * y))` | ✅ min/max açılımı | taranmadı |
| 10 | `gcd(x, y) = gcd(x, max(y, gcd(x, y)))` | ✅ grind | yok |
| 11 | `max(x, 1) = max(x, gcd(y, max(x, 1)))` | ✅ min/max açılımı | taranmadı |
| 12 | `max(x, 1) = gcd((x * y), max(x, 1))` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece12 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
