# Günlük keşif · 2026-12-09-gece16

İşlemler: `+ - max` · sabitler: `[0, 1, 2]` · boyut ≤ 7 · 178962 terim → 292756982 ham eşit çift → **210 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, (y + (1 - x))) = max(x, y) + (1 - x)` | ✅ omega | yok |
| 2 | `x - (y + (2 - x)) = x - max(y, (2 - x))` | ✅ omega | yok |
| 3 | `max(x, (1 + (y - x))) = max(x, ((y + 1) - x))` | ✅ omega | yok |
| 4 | `x + max(1, (y - 1)) = (x + max(y, 2)) - 1` | ✅ omega | yok |
| 5 | `x - max(1, (y - 1)) = (x + 1) - max(y, 2)` | ✅ omega | yok |
| 6 | `max(x, (2 - (x + y))) = max(x, (2 - max(x, y)))` | ✅ omega | yok |
| 7 | `x + (2 - (1 - y)) = (x + 2) - (1 - y)` | ✅ omega | yok |
| 8 | `x - (2 - (1 - y)) = (x + (1 - y)) - 2` | ✅ omega | yok |
| 9 | `x + (max(x, y) - 1) = (x + max(x, y)) - 1` | ✅ omega | taranmadı |
| 10 | `max(1, (x + (x - y))) = (x - y) + max(x, 1)` | ✅ omega | taranmadı |
| 11 | `1 - (x - (y - x)) = 1 - ((x + x) - y)` | ✅ omega | taranmadı |
| 12 | `1 - (x - (y + 1)) = 2 - max(1, (x - y))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece16 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
