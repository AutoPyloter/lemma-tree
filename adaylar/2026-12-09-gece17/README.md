# Günlük keşif · 2026-12-09-gece17

İşlemler: `+ - min` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 327891504 ham eşit çift → **81 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(1, (x - (y - x))) = min(1, ((x + x) - y))` | ✅ omega | yok |
| 2 | `(x - y) + (x - 1) = (x + (x - y)) - 1` | ✅ omega | yok |
| 3 | `(x - y) + (1 - y) = (x + (1 - y)) - y` | ✅ omega | yok |
| 4 | `min(x, y) + (x - 1) = (x + min(x, y)) - 1` | ✅ omega | yok |
| 5 | `(x + 1) - (y + y) = (1 + (x - y)) - y` | ✅ omega | yok |
| 6 | `x - (y - 1) = x - (y - min(x, 1))` | ✅ omega | yok |
| 7 | `min(x, (y - 1)) = min(x, (y - min(x, 1)))` | ✅ omega | yok |
| 8 | `x - (1 - y) = min(x, (y + (x - 1)))` | ✅ omega | yok |
| 9 | `x - (1 - y) = x - (1 - min(x, y))` | ✅ omega | taranmadı |
| 10 | `1 - (x + y) = 1 - (x + (y - x))` | ✅ omega | taranmadı |
| 11 | `min(1, (x + y)) = min(1, (x + (x + y)))` | ✅ omega | taranmadı |
| 12 | `min(1, (x + y)) = min(1, (x + (y - x)))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece17 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
