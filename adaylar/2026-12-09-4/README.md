# Günlük keşif · 2026-12-09-4

İşlemler: `+ - max min` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 287563455 ham eşit çift → **50 yasa** → 9 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 5**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - y = x - min(y, (x + z))` | ✅ omega | yok |
| 2 | `x - y = min((x - y), (x + z))` | ✅ omega | yok |
| 3 | `min(x, y) = min(x, (y + (y - x)))` | ✅ omega | yok |
| 4 | `min(x, y) = (x + y) - max(x, y)` | ✅ omega | yok |
| 5 | `x - y = min(x, (x - y))` | ✅ omega | yok |
| 6 | `x - y = x - min(x, y)` | ✅ omega | var: exact Nat.sub_eq_sub_min x y |
| 7 | `x - y = max(x, y) - y` | ✅ omega | var: exact Nat.sub_eq_max_sub x y |
| 8 | `max(x, y) = x + (y - x)` | ✅ omega | var: exact Eq.symm add_tsub_eq_max |
| 9 | `min(x, y) = x - (x - y)` | ✅ omega | var: exact Eq.symm (Nat.sub_sub_eq_min x y) |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
