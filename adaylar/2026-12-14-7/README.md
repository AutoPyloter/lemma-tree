# Günlük keşif · 2026-12-14-7

İşlemler: `+ - lcm` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 308459568 ham eşit çift → **87 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 3**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `lcm(x, (y + (x - 1))) = lcm(x, ((x + y) - 1))` | ✅ durum ayrımı | yok |
| 2 | `lcm(x, (y - (x - 1))) = lcm(x, ((y + 1) - x))` | ❌ | taranmadı |
| 3 | `x + (lcm(x, y) - y) = (x + lcm(x, y)) - y` | ❌ | taranmadı |
| 4 | `lcm(x, y) + (x - 1) = (x + lcm(x, y)) - 1` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |
| 5 | `1 - (x - y) = 1 - lcm(x, (x - y))` | ❌ | taranmadı |
| 6 | `lcm(x, y) = lcm(x, y) - (1 - x)` | ✅ durum ayrımı | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-14-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
