# Günlük keşif · 2026-12-19-2

İşlemler: `- min lcm` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 1031647665 ham eşit çift → **107 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - min(y, lcm(x, z)) = x - min(y, lcm(y, z))` | ❌ | taranmadı |
| 2 | `x - lcm(y, z) = x - lcm(y, min(x, z))` | ❌ | taranmadı |
| 3 | `lcm(x, (y - x)) = lcm(min(x, y), (y - x))` | ❌ | taranmadı |
| 4 | `x - y = x - lcm(y, min(x, y))` | ❌ | taranmadı |
| 5 | `x - y = lcm((x - y), min(x, 1))` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-19-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
