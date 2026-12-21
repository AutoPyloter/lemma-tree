# Günlük keşif · 2026-12-21-4

İşlemler: `- gcd % pi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 137487513 ham eşit çift → **149 yasa** → 10 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, (y - z)) - y = (x % (y - z)) - y` | ❌ | taranmadı |
| 2 | `gcd(x, (y % z)) - y = (x % (y % z)) - y` | ❌ | taranmadı |
| 3 | `gcd(x, ((y - x) % y)) = gcd(x, ((y % x) % y))` | ❌ | taranmadı |
| 4 | `(x % y) - gcd(x, y) = (x - gcd(x, y)) % y` | ❌ | taranmadı |
| 5 | `x % (x - π(x)) = π(x) % (x - π(x))` | ❌ | taranmadı |
| 6 | `gcd(x, (x % y)) = gcd(x, (x - (x % y)))` | ✅ grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two] | yok |
| 7 | `gcd(x, (x % y)) = gcd(x, ((x - y) % y))` | ❌ | taranmadı |
| 8 | `(x - y) % y = x % gcd(y, (y - x))` | ❌ | taranmadı |
| 9 | `x % π(x) = (x - π(x)) % π(x)` | ❌ | taranmadı |
| 10 | `π(π(x)) = x % (x - π(π(x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-21-4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
