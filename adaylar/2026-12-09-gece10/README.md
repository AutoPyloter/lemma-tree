# Günlük keşif · 2026-12-09-gece10

İşlemler: `- min gcd` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 78053214 ham eşit çift → **49 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (gcd(x, y) - z)) = min(x, gcd(x, y)) - z` | ✅ min/max açılımı | taranmadı |
| 2 | `min(x, (gcd(y, z) - y)) = min(z, (gcd(x, y) - y))` | ✅ min/max açılımı | taranmadı |
| 3 | `min(x, (gcd(y, z) - y)) = min(x, gcd(y, z)) - y` | ✅ min/max açılımı | taranmadı |
| 4 | `min(x, (gcd(y, z) - y)) = gcd(y, min(x, z)) - y` | ✅ min/max açılımı | taranmadı |
| 5 | `gcd(x, (y - z)) - x = (gcd(x, y) - x) - z` | ✅ min/max açılımı | taranmadı |
| 6 | `gcd(x, (x - y)) = min(x, gcd(x, (x - y)))` | ✅ min/max açılımı | taranmadı |
| 7 | `gcd(x, (x - y)) = gcd(x, min(y, (x - y)))` | ✅ min/max açılımı | taranmadı |
| 8 | `gcd(x, (x - y)) = min(x, gcd(y, (x - y)))` | ✅ min/max açılımı | taranmadı |
| 9 | `gcd(x, (x - y)) = gcd((x - y), min(x, y))` | ✅ min/max açılımı | taranmadı |
| 10 | `gcd(x, y) - x = min(y, (gcd(x, y) - x))` | ✅ min/max açılımı | taranmadı |
| 11 | `gcd(x, y) - x = gcd(x, (y - x)) - x` | ✅ min/max açılımı | taranmadı |
| 12 | `gcd(x, y) - x = gcd(y, min(x, y)) - x` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece10 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
