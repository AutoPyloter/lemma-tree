# Günlük keşif · 2026-12-09-2

İşlemler: `+ - max` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 88120186 ham eşit çift → **59 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `(x - y) + (1 - x) = max((x - y), (1 - x))` | ✅ omega | yok |
| 2 | `x + (y - z) = max(x, ((x + y) - z))` | ✅ omega | yok |
| 3 | `x + (y - z) = (x + max(y, z)) - z` | ✅ omega | yok |
| 4 | `x - (x - y) = x - (max(x, 1) - y)` | ✅ omega | yok |
| 5 | `x - (y - x) = x - (y - max(x, 1))` | ✅ omega | yok |
| 6 | `x - (y - x) = x - (max(y, 1) - x)` | ✅ omega | yok |
| 7 | `max(x, (1 - y)) = max(x, (1 - (x + y)))` | ✅ omega | taranmadı |
| 8 | `max(x, (1 - y)) = max(x, (1 - (y - x)))` | ✅ omega | taranmadı |
| 9 | `max(1, (x + y)) = max((x + y), (1 - x))` | ✅ omega | taranmadı |
| 10 | `max(x, 1) - y = max(x, (1 - y)) - y` | ✅ omega | taranmadı |
| 11 | `x - (y + z) = (x - y) - z` | ✅ omega | taranmadı |
| 12 | `x + y = max((x + y), (x - z))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
