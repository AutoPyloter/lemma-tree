# Günlük keşif · 2026-12-16-9

İşlemler: `min * gcd lcm` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 718560615 ham eşit çift → **64 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 3**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `lcm(x, gcd(y, (x * z))) = gcd(lcm(x, y), (x * z))` | ❌ | taranmadı |
| 2 | `min(x, (x * y)) = lcm(x, min(x, (x * y)))` | ✅ EBOB şablonu | yok |
| 3 | `x * y = lcm((x * y), gcd(x, z))` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |
| 4 | `x * y = lcm(min(x, y), (x * y))` | ✅ EBOB şablonu | yok |
| 5 | `x * y = gcd(x, y) * lcm(x, y)` | ✅ gcd simp | var: exact Eq.symm (Nat.gcd_mul_lcm x y) |
| 6 | `lcm(x, y) = gcd((x * y), lcm(x, y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-16-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
