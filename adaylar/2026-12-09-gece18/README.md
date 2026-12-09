# Günlük keşif · 2026-12-09-gece18

İşlemler: `- max min` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 91476366 ham eşit çift → **44 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 7**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `(x - y) - z = (x - z) - y` | ✅ omega | var: exact Nat.sub_right_comm x y z |
| 2 | `x - y = x - min(y, max(x, z))` | ✅ omega | yok |
| 3 | `x - y = min((x - y), max(x, z))` | ✅ omega | yok |
| 4 | `x - y = max(x, (y - z)) - y` | ✅ omega | yok |
| 5 | `x - y = max(x, min(y, z)) - y` | ✅ omega | yok |
| 6 | `x - y = (x - y) - (y - x)` | ✅ omega | yok |
| 7 | `max(x, y) = max(x, (y - (x - y)))` | ✅ omega | yok |
| 8 | `x = max(x, min(y, (x - z)))` | ✅ omega | yok |
| 9 | `x = min(x, max(y, max(x, z)))` | ✅ omega | taranmadı |
| 10 | `x = max(x, min(y, min(x, z)))` | ✅ omega | taranmadı |
| 11 | `x = max(x, ((x - y) - z))` | ✅ omega | taranmadı |
| 12 | `x = max(x, (min(x, y) - z))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece18 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
