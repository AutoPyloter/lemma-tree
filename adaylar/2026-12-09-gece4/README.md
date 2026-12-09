# Günlük keşif · 2026-12-09-gece4

İşlemler: `+ - *` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 298752185 ham eşit çift → **119 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x - (y - z)) = x - ((x + z) - y)` | ✅ omega | yok |
| 2 | `x - (y + (x * z)) = (x - y) * (1 - z)` | ✅ min/max açılımı | taranmadı |
| 3 | `x + (y - (y - z)) = (x + y) - (y - z)` | ✅ omega | yok |
| 4 | `x - (y - (y - z)) = (x + (y - z)) - y` | ✅ omega | yok |
| 5 | `x + (x - (1 - y)) = (x + x) - (1 - y)` | ✅ omega | yok |
| 6 | `x - (x - (1 - y)) = x - (y + (x - 1))` | ✅ omega | yok |
| 7 | `x - (y - (x - y)) = x - ((y + y) - x)` | ✅ omega | yok |
| 8 | `x * (y + (x - 1)) = x * ((x + y) - 1)` | ✅ grind | taranmadı |
| 9 | `x - (y - (x - 1)) = x - ((y + 1) - x)` | ✅ omega | taranmadı |
| 10 | `x * (y - (x - 1)) = x * ((y + 1) - x)` | ✅ grind | taranmadı |
| 11 | `x + (y * (x - 1)) = (x + (x * y)) - y` | ✅ min/max açılımı | taranmadı |
| 12 | `x + (y * (y - 1)) = (x + (y * y)) - y` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
