# Günlük keşif · 2026-12-09-gece7

İşlemler: `+ - max *` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 226879890 ham eşit çift → **87 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 5**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x * (y + z)) = x - (x * max(y, z))` | ✅ min/max açılımı | taranmadı |
| 2 | `max(x, (y + (x - z))) = max(y, (x + (y - z)))` | ✅ omega | yok |
| 3 | `x + (y - max(x, z)) = max(x, (y - (z - x)))` | ✅ omega | yok |
| 4 | `x - (y + (x * z)) = x - max(y, (x * z))` | ✅ min/max açılımı | taranmadı |
| 5 | `x + (y - (x * y)) = max(x, (y - (x * y)))` | ✅ min/max açılımı | taranmadı |
| 6 | `max(x, (y + (y - x))) = max(x, ((y + y) - x))` | ✅ omega | yok |
| 7 | `max(x, (y + (y - x))) = max(x, y) + (y - x)` | ✅ omega | yok |
| 8 | `x + ((x * y) - y) = (x + (x * y)) - y` | ✅ min/max açılımı | taranmadı |
| 9 | `x + ((y * y) - y) = (x + (y * y)) - y` | ✅ min/max açılımı | taranmadı |
| 10 | `x - ((y * y) - y) = (x + y) - (y * y)` | ✅ min/max açılımı | taranmadı |
| 11 | `(x + x) - (y + y) = (x + (x - y)) - y` | ✅ omega | yok |
| 12 | `(x * x) - (y * y) = (x + y) * (x - y)` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
