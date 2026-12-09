# Günlük keşif · 2026-12-09-gece15

İşlemler: `+ min gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 164582848 ham eşit çift → **46 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(1, (x + (y + z))) = min(1, (x + gcd(y, z)))` | ✅ min/max açılımı | taranmadı |
| 2 | `gcd(x, min(x, (1 + 1))) = min(x, gcd(x, (1 + 1)))` | ✅ min/max açılımı | taranmadı |
| 3 | `min(x, gcd(x, y)) = min((x + x), gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 4 | `gcd(x, min(y, 1)) = gcd((x + y), min(y, 1))` | ✅ min/max açılımı | taranmadı |
| 5 | `min(1, (x + y)) = gcd(x, min(1, (x + y)))` | ✅ min/max açılımı | taranmadı |
| 6 | `min(1, (x + y)) = gcd(min(x, 1), min(y, 1))` | ✅ min/max açılımı | taranmadı |
| 7 | `min(1, (x + y)) = min(1, gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 8 | `gcd(x, y) = gcd(x, gcd(y, min(x, y)))` | ✅ grind | yok |
| 9 | `gcd(x, y) = gcd(x, min(y, gcd(x, y)))` | ✅ grind | yok |
| 10 | `gcd(x, y) = gcd((x + y), min(x, y))` | ✅ min/max açılımı | taranmadı |
| 11 | `gcd(x, y) = min((x + y), gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 12 | `min(x, 1) = min(x, gcd(y, min(x, 1)))` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece15 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
