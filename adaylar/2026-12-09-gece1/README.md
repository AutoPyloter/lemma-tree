# Günlük keşif · 2026-12-09-gece1

İşlemler: `+ max *` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 78939751 ham eşit çift → **45 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x + max(x, max(y, 1)) = max(1, (x + max(x, y)))` | ✅ omega | yok |
| 2 | `max(x, (y * (x + y))) = (x + y) * max(y, 1)` | ✅ min/max açılımı | yok |
| 3 | `max(x, (y * max(x, y))) = max(x, y) * max(y, 1)` | ✅ min/max açılımı | yok |
| 4 | `max(x, (y + (x * y))) = y + max(x, (x * y))` | ✅ min/max açılımı | yok |
| 5 | `x * (y + (y + y)) = y * (x + (x + x))` | ✅ ring | yok |
| 6 | `x * max(y, (1 + 1)) = max((x + x), (x * y))` | ✅ min/max açılımı | yok |
| 7 | `x + max(1, (x + y)) = max(1, (x + (x + y)))` | ✅ omega | taranmadı |
| 8 | `max(1, (x + (x * y))) = (x * y) + max(x, 1)` | ✅ grind | taranmadı |
| 9 | `max((x + x), (y + y)) = max(x, y) + max(x, y)` | ✅ omega | taranmadı |
| 10 | `max((x * x), (y * y)) = max(x, y) * max(x, y)` | ✅ min/max açılımı | taranmadı |
| 11 | `x + max(1, (x * x)) = max(1, (x + (x * x)))` | ✅ min/max açılımı | taranmadı |
| 12 | `x * (y + z) = (x * y) + (x * z)` | ✅ ring | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece1 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
