# Günlük keşif · 2026-12-09-gece20

İşlemler: `- min` · sabitler: `[0, 1, 2]` · boyut ≤ 7 · 53646 terim → 293647686 ham eşit çift → **99 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, ((1 - y) - z)) = min(x, (1 - y)) - z` | ✅ omega | yok |
| 2 | `min(x, (y - (2 - y))) = min(x, y) - (2 - y)` | ✅ omega | yok |
| 3 | `x - (2 - min(y, 1)) = (x - 1) - (1 - y)` | ✅ omega | yok |
| 4 | `x - (2 - (1 - y)) = (x - 1) - min(y, 1)` | ✅ omega | yok |
| 5 | `min(x, ((2 - x) - y)) = min((x - y), (2 - x))` | ✅ omega | yok |
| 6 | `min(x, ((2 - x) - y)) = min(x, (2 - x)) - y` | ✅ omega | yok |
| 7 | `min(x, ((2 - y) - y)) = min(x, (2 - y)) - y` | ✅ omega | yok |
| 8 | `min(x, ((2 - y) - y)) = (min(x, 2) - y) - y` | ✅ omega | yok |
| 9 | `1 - (2 - (x - y)) = min(1, ((x - y) - 1))` | ✅ omega | taranmadı |
| 10 | `1 - (2 - (x - y)) = min(2, (x - y)) - 1` | ✅ omega | taranmadı |
| 11 | `1 - (2 - min(x, y)) = min(1, (min(x, y) - 1))` | ✅ omega | taranmadı |
| 12 | `1 - (2 - min(x, y)) = min(x, min(y, 2)) - 1` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece20 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
