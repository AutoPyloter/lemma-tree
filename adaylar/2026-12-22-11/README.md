# Günlük keşif · 2026-12-22-11

İşlemler: `- * %` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 848517978 ham eşit çift → **267 yasa** → 13 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 3**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (y - (y % x)) = x % (1 - (x - y))` | ❌ | taranmadı |
| 2 | `x * ((y - x) % x) = x * ((y % x) % y)` | ❌ | taranmadı |
| 3 | `1 - (x * (y - x)) = 1 - ((y - x) % y)` | ❌ | taranmadı |
| 4 | `(x - 1) % (1 - y) = ((x * y) - 1) % x` | ❌ | taranmadı |
| 5 | `(x - (y % x)) % x = (y * (x - 1)) % x` | ❌ | taranmadı |
| 6 | `x % (x * (x - 1)) = x * (x % (x - 1))` | ❌ | taranmadı |
| 7 | `x * (y - x) = (x % y) * (y - x)` | ✅ durum ayrımı | yok |
| 8 | `1 - (x - y) = 1 - (x * (x - y))` | ❌ | taranmadı |
| 9 | `x * (y - 1) = (x * y) - x` | ❌ | taranmadı |
| 10 | `x * y = (x * y) - (1 - x)` | ✅ grind | yok |
| 11 | `x % y = (x % y) - (1 - x)` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |
| 12 | `x - 1 = (x - 1) * (1 % x)` | ❌ | taranmadı |
| 13 | `x - 1 = ((x * x) - 1) % x` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-22-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
