# Günlük keşif · 2026-12-17-12

İşlemler: `- max % minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 90496190 ham eşit çift → **226 yasa** → 22 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x % max(x, y)) = x % (x % max(x, y))` | ✅ durum ayrımı | yok |
| 2 | `x - (max(x, y) % x) = x - ((y % x) % y)` | ❌ | taranmadı |
| 3 | `minFac((x - (minFac(x) % x))) = minFac((x % (minFac(x) % x)))` | ❌ | taranmadı |
| 4 | `x % max(x, minFac(y)) = x % minFac(max(x, minFac(y)))` | ❌ | taranmadı |
| 5 | `(x % minFac(y)) % x = (x - minFac(y)) % minFac(y)` | ❌ | taranmadı |
| 6 | `x % (minFac(x) % x) = minFac(x) - (minFac(x) % x)` | ❌ | taranmadı |
| 7 | `(x % y) - z = (max(x, z) % y) - z` | ❌ | taranmadı |
| 8 | `(x - y) % minFac(y) = max(x, y) % minFac(y)` | ❌ | taranmadı |
| 9 | `x % max(x, y) = (x % y) - (x - y)` | ❌ | taranmadı |
| 10 | `x % max(x, y) = (x - (x - y)) % y` | ✅ EBOB şablonu | yok |
| 11 | `max(x, (y - x)) = max(x, (y - (x % y)))` | ✅ durum ayrımı | yok |
| 12 | `x % (y - x) = max(x, y) % (y - x)` | ❌ | taranmadı |
| 13 | `minFac((minFac(x) % x)) = max(minFac(0), (minFac(x) % x))` | ❌ | taranmadı |
| 14 | `minFac(x) - y = minFac(max(y, minFac(x))) - y` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx <;> rcases Nat.lt_or_ge y 2 with hy | hy) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 15 | `x - y = max(x, (y % z)) - y` | ❌ | taranmadı |
| 16 | `(x - y) % y = max(x, y) % y` | ❌ | taranmadı |
| 17 | `max(x, y) = max(x, (y % (x - y)))` | ❌ | taranmadı |
| 18 | `minFac(x) = minFac(max(x, (minFac(x) % y)))` | ❌ | taranmadı |
| 19 | `minFac(x) = minFac((x % (x - minFac(x))))` | ❌ | taranmadı |
| 20 | `minFac(x) = minFac(max(x, (minFac(x) - x)))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 21 | `minFac(x) = minFac(max(x, (minFac(0) - x)))` | ✅ durum ayrımı | yok |
| 22 | `minFac(x) = minFac(max(x, (minFac(0) % x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-12 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
