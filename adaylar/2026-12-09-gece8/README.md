# Günlük keşif · 2026-12-09-gece8

İşlemler: `- max min *` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 606214206 ham eşit çift → **104 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 4**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (x * (y - x))) = min(x, (y * (y - x)))` | ✅ min/max açılımı | taranmadı |
| 2 | `x - min(y, z) = max((x - y), (x - z))` | ✅ omega | var: exact Eq.symm (Nat.sub_max_sub_left x y z) |
| 3 | `x - (y * z) = x - (y * min(x, z))` | ✅ min/max açılımı | taranmadı |
| 4 | `(x - y) - z = min(x, ((x - y) - z))` | ✅ omega | yok |
| 5 | `min(x, y) - z = min(x, (min(x, y) - z))` | ✅ omega | yok |
| 6 | `min(x, y) - z = min(x, y) - min(x, z)` | ✅ omega | yok |
| 7 | `min(x, y) - z = min((x - z), (y - z))` | ✅ omega | var: exact Eq.symm (Nat.sub_min_sub_right x y z) |
| 8 | `min(x, y) - z = min(x, max(y, z)) - z` | ✅ omega | yok |
| 9 | `x * max(x, y) = max(x, (x * max(x, y)))` | ✅ min/max açılımı | taranmadı |
| 10 | `x - (x * y) = x - (x * (x * y))` | ✅ min/max açılımı | taranmadı |
| 11 | `x - (x * y) = x - (x * (y * y))` | ✅ min/max açılımı | taranmadı |
| 12 | `x - (x * y) = x - max(y, (x * y))` | ✅ durum ayrımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
