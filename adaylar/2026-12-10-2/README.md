# Günlük keşif · 2026-12-10-2

İşlemler: `+ gcd lcm phi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 65953124 ham eşit çift → **44 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd((x + y), lcm(x, z)) = gcd((x + y), lcm(y, z))` | ❌ | taranmadı |
| 2 | `lcm(x, gcd(y, (x + x))) = gcd((x + x), lcm(x, y))` | ❌ | taranmadı |
| 3 | `gcd(x, φ((x + x))) = gcd(x, (φ(x) + φ(x)))` | ❌ | taranmadı |
| 4 | `gcd(x, lcm(y, z)) = gcd(x, lcm(y, (x + z)))` | ❌ | taranmadı |
| 5 | `lcm(x, lcm(y, z)) = lcm(y, lcm(x, z))` | ✅ grind | yok |
| 6 | `gcd(x, y) = gcd(x, (y + lcm(x, z)))` | ❌ | taranmadı |
| 7 | `x + x = lcm((x + x), gcd(x, y))` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |
| 8 | `x + y = lcm((x + y), gcd(x, y))` | ❌ | taranmadı |
| 9 | `gcd(x, y) = gcd(x, lcm(y, (x + y)))` | ❌ | taranmadı |
| 10 | `gcd(x, y) = gcd((x + y), lcm(x, y))` | ❌ | taranmadı |
| 11 | `φ(x) = gcd(φ(x), φ((x + x)))` | ❌ | taranmadı |
| 12 | `lcm(x, y) = lcm(x, lcm(x, y))` | ✅ grind | var: exact Eq.symm (Nat.lcm_lcm_self_right_left x y) |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
