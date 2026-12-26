# Günlük keşif · 2026-12-26-9

İşlemler: `- lcm` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 9328837507 ham eşit çift → **82 yasa** → 16 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - lcm(x, lcm(y, (z - x))) = x - lcm(y, lcm(z, (z - x)))` | ❌ | taranmadı |
| 2 | `x - lcm(x, ((y - x) - z)) = x - lcm(y, ((y - x) - z))` | ❌ | taranmadı |
| 3 | `x - (y - (y - lcm(x, z))) = x - (y - (y - lcm(y, z)))` | ❌ | taranmadı |
| 4 | `x - (x - lcm(x, (x - y))) = x - (y - lcm(x, (x - y)))` | ❌ | taranmadı |
| 5 | `x - (lcm(x, (y - x)) - x) = x - (lcm(y, (y - x)) - y)` | ❌ | taranmadı |
| 6 | `x - lcm(x, (y - z)) = x - lcm(x, lcm(y, (y - z)))` | ❌ | taranmadı |
| 7 | `lcm(x, y) - lcm(x, z) = lcm(x, (lcm(x, y) - lcm(x, z)))` | ❌ | taranmadı |
| 8 | `(lcm(x, y) - x) - x = lcm(x, ((lcm(x, y) - x) - x))` | ❌ | taranmadı |
| 9 | `lcm(x, (y - z)) = lcm((y - z), (x - (z - y)))` | ❌ | taranmadı |
| 10 | `lcm(x, (y - z)) = lcm(x, (y - z)) - (z - y)` | ❌ | taranmadı |
| 11 | `x - lcm(y, z) = x - lcm(y, (x - (x - z)))` | ❌ | taranmadı |
| 12 | `x - lcm(y, z) = x - (lcm(y, z) - (y - x))` | ❌ | taranmadı |
| 13 | `x - y = (x - y) - lcm(z, (y - x))` | ❌ | taranmadı |
| 14 | `lcm(x, y) = lcm(x, y) - (z - lcm(x, z))` | ❌ | taranmadı |
| 15 | `x - y = x - lcm(y, (x - (x - y)))` | ❌ | taranmadı |
| 16 | `lcm(x, y) = lcm(x, lcm(y, (x - (x - y))))` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-26-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
