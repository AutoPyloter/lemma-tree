# Günlük keşif · 2026-12-09-gece2

İşlemler: `+ min *` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 378219885 ham eşit çift → **56 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, min(y, (x * z))) = min(x, y) * min(z, 1)` | ✅ durum ayrımı | yok |
| 2 | `min(1, (x + min(y, z))) = min(1, (x + (y * z)))` | ✅ min/max açılımı | taranmadı |
| 3 | `x + min(y, (x * y)) = (x + y) * min(x, 1)` | ✅ min/max açılımı | yok |
| 4 | `x * min(y, (1 + 1)) = min((x + x), (x * y))` | ✅ min/max açılımı | yok |
| 5 | `min((x + x), (y + y)) = min(x, y) + min(x, y)` | ✅ omega | yok |
| 6 | `min((x * x), (y * y)) = min(x, y) * min(x, y)` | ✅ min/max açılımı | yok |
| 7 | `min(x, (x * y)) = min(x, (y * (x + z)))` | ✅ durum ayrımı | yok |
| 8 | `min(x, (y + z)) = min(x, (y + min(x, z)))` | ✅ omega | taranmadı |
| 9 | `x + min(y, z) = min((x + y), (x + z))` | ✅ omega | taranmadı |
| 10 | `x * min(y, z) = min((x * y), (x * z))` | ✅ min/max açılımı | taranmadı |
| 11 | `min(x, (y * z)) = min(x, (y * min(x, z)))` | ✅ durum ayrımı | taranmadı |
| 12 | `x + (x * y) = x * (y + min(x, 1))` | ✅ grind | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
