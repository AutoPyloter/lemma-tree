# Günlük keşif · 2026-12-09-gece19

İşlemler: `+ max min` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 102706902 ham eşit çift → **32 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 7**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(1, (x + min(x, y))) = min(x, y) + max(x, 1)` | ✅ omega | yok |
| 2 | `max(x, min(y, 1)) = min((x + y), max(x, 1))` | ✅ omega | yok |
| 3 | `x + y = max((x + y), min(x, z))` | ✅ omega | yok |
| 4 | `min(1, (x + y)) = min(1, max(x, y))` | ✅ omega | yok |
| 5 | `x + y = max(x, y) + min(x, y)` | ✅ omega | var: exact Eq.symm (max_add_min x y) |
| 6 | `max(x, y) = min((x + y), max(x, y))` | ✅ omega | yok |
| 7 | `x + max(x, 1) = max(1, (x + x))` | ✅ omega | yok |
| 8 | `x + 1 = max(1, (x + min(x, 1)))` | ✅ omega | yok |
| 9 | `x = min(x, (y + (x + z)))` | ✅ omega | taranmadı |
| 10 | `x = min(x, max(y, (x + z)))` | ✅ omega | taranmadı |
| 11 | `x = min(x, (y + max(x, z)))` | ✅ omega | taranmadı |
| 12 | `x + y = max(x, (x + y))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece19 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
