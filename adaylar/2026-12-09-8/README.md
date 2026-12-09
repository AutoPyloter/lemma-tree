# Günlük keşif · 2026-12-09-8

İşlemler: `* gcd minfac` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 81757509 ham eşit çift → **35 yasa** → 15 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, minFac((x * y))) = gcd(minFac(x), minFac((x * y)))` | ❌ | taranmadı |
| 2 | `gcd(minFac(0), (x * y)) = gcd(minFac(0), (x * minFac(y)))` | ❌ | taranmadı |
| 3 | `minFac(gcd(x, y)) = minFac(gcd(x, (y * minFac(y))))` | ❌ | taranmadı |
| 4 | `gcd(x, minFac(y)) = gcd(minFac(y), minFac(gcd(x, y)))` | ❌ | taranmadı |
| 5 | `gcd(x, minFac(y)) = gcd(minFac(y), (x * minFac(x)))` | ❌ | taranmadı |
| 6 | `minFac(gcd(x, y)) = minFac(gcd(x, (y * y)))` | ❌ | taranmadı |
| 7 | `minFac(gcd(x, y)) = gcd(x, minFac(gcd(x, y)))` | ❌ | taranmadı |
| 8 | `minFac((x * y)) = minFac((x * minFac(y)))` | ❌ | taranmadı |
| 9 | `gcd(x, minFac(y)) = minFac(gcd(x, minFac(y)))` | ❌ | taranmadı |
| 10 | `minFac(x) = minFac(gcd(x, (y * minFac(x))))` | ❌ | taranmadı |
| 11 | `minFac(x) = minFac((x * gcd(y, minFac(x))))` | ❌ | taranmadı |
| 12 | `minFac(0) = minFac((x * (y * minFac(0))))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx <;> rcases Nat.lt_or_ge y 2 with hy | hy) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 13 | `gcd(x, minFac(0)) = gcd(minFac(x), minFac(0))` | ❌ | taranmadı |
| 14 | `minFac(x) = minFac((x * gcd(x, y)))` | ❌ | taranmadı |
| 15 | `minFac(x) = gcd(minFac(x), (x * y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
