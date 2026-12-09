# Günlük keşif · 2026-12-09-gece11

İşlemler: `+ - min *` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 589840122 ham eşit çift → **90 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (y + (x - z))) = x - (min(x, z) - y)` | ✅ omega | yok |
| 2 | `x + (y - min(x, z)) = y + (x - min(y, z))` | ✅ omega | yok |
| 3 | `min(x, (y - (x - y))) = min(x, ((y + y) - x))` | ✅ omega | yok |
| 4 | `x - (x * y) = x - (y * (x + z))` | ✅ min/max açılımı | taranmadı |
| 5 | `x - (y - z) = min(x, ((x + z) - y))` | ✅ omega | yok |
| 6 | `x - (y - z) = (x + min(y, z)) - y` | ✅ omega | yok |
| 7 | `min(x, (y - z)) = x - ((x + z) - y)` | ✅ omega | yok |
| 8 | `x - min(y, z) = (x + (y - z)) - y` | ✅ omega | taranmadı |
| 9 | `x - (x * y) = x - (y + (x * y))` | ✅ min/max açılımı | taranmadı |
| 10 | `min(x, (x * y)) = min(x, (x * (x * y)))` | ✅ durum ayrımı | taranmadı |
| 11 | `min(x, (x * y)) = min(x, (x * (y * y)))` | ✅ durum ayrımı | taranmadı |
| 12 | `min(x, (x * y)) = min(x, (y + (x * y)))` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
