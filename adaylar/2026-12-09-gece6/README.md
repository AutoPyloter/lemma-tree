# Günlük keşif · 2026-12-09-gece6

İşlemler: `- max min` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 352017421 ham eşit çift → **103 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, max(y, (x - z))) = max(min(x, y), (x - z))` | ✅ omega | yok |
| 2 | `x - (y - (z - x)) = min(x, (max(x, z) - y))` | ✅ omega | yok |
| 3 | `min(x, (y - (z - x))) = x - (max(x, z) - y)` | ✅ omega | yok |
| 4 | `min(x, (1 - max(y, z))) = min(x, (1 - y)) - z` | ✅ omega | yok |
| 5 | `min(x, (y - (x - y))) = min(x, y) - (x - y)` | ✅ omega | yok |
| 6 | `max(x, (y - (1 - x))) = max(x, y) - (1 - x)` | ✅ omega | yok |
| 7 | `max(x, max(1, (y - x))) = max(x, (max(y, 1) - x))` | ✅ omega | taranmadı |
| 8 | `max((x - y), (1 - x)) = max(x, 1) - min(x, y)` | ✅ omega | taranmadı |
| 9 | `max(min(x, y), (1 - x)) = max(x, 1) - (x - y)` | ✅ omega | taranmadı |
| 10 | `max(1, (x - y)) - y = (max(x, 1) - y) - y` | ✅ omega | taranmadı |
| 11 | `x - max(y, z) = x - max(y, min(x, z))` | ✅ omega | taranmadı |
| 12 | `x - max(y, z) = min((x - y), (x - z))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece6 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
