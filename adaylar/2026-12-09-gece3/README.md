# Günlük keşif · 2026-12-09-gece3

İşlemler: `- max *` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 73993470 ham eşit çift → **66 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x - (y - z)) = y - max(z, (y - x))` | ✅ omega | yok |
| 2 | `x - max(y, (x * z)) = (x - y) - (x * z)` | ✅ min/max açılımı | taranmadı |
| 3 | `x - (y - (y - z)) = max((x - y), (x - z))` | ✅ omega | yok |
| 4 | `x * max(y, (y * z)) = y * max(x, (x * z))` | ✅ min/max açılımı | yok |
| 5 | `x - (max(x, y) - z) = z - (max(y, z) - x)` | ✅ omega | yok |
| 6 | `x - (x * y) = x - (y * max(x, z))` | ✅ min/max açılımı | taranmadı |
| 7 | `max(x, (y - z)) = max(x, (max(x, y) - z))` | ✅ omega | yok |
| 8 | `x * (y - z) = (x * y) - (x * z)` | ✅ min/max açılımı | taranmadı |
| 9 | `x - max(y, z) = (x - y) - (z - y)` | ✅ omega | yok |
| 10 | `x * max(y, z) = max((x * y), (x * z))` | ✅ min/max açılımı | taranmadı |
| 11 | `max(x, y) - z = max((x - z), (y - z))` | ✅ omega | taranmadı |
| 12 | `x * (x - y) = (x - y) * max(x, y)` | ✅ grind | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
