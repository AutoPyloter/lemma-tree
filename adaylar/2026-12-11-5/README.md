# Günlük keşif · 2026-12-11-5

İşlemler: `+ min * %` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 553233825 ham eşit çift → **87 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * (y % min(x, y)) = x * ((y % x) % y)` | ❌ | taranmadı |
| 2 | `(x * x) % (x + y) = (y * y) % (x + y)` | ❌ | taranmadı |
| 3 | `(x * y) % z = (x * (y + z)) % z` | ❌ | taranmadı |
| 4 | `x % (y * y) = x % (y * min(x, y))` | ❌ | taranmadı |
| 5 | `x % y = (x + (y * z)) % y` | ✅ gcd simp | var: exact Eq.symm (Nat.add_mul_mod_self_left x y z) |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-11-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
