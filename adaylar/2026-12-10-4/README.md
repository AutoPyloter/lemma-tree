# Günlük keşif · 2026-12-10-4

İşlemler: `max min *` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 96475329 ham eşit çift → **27 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * x = max((x * x), min(x, y))` | ✅ min/max açılımı | yok |
| 2 | `x * y = max(x, y) * min(x, y)` | ✅ grind | var: exact Eq.symm (max_mul_min x y) |
| 3 | `x * y = max(min(x, y), (x * y))` | ✅ durum ayrımı | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
