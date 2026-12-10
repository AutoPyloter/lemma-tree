# Günlük keşif · 2026-12-10-7

İşlemler: `max * minfac` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 8395383 ham eşit çift → **30 yasa** → 7 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(max(x, minFac((x * y)))) = minFac((x * max(x, minFac(y))))` | ❌ | taranmadı |
| 2 | `minFac(max(x, minFac((x * y)))) = max(minFac(x), minFac((x * y)))` | ❌ | taranmadı |
| 3 | `max(minFac(x), minFac(y)) = minFac(max(minFac(x), minFac(y)))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx <;> rcases Nat.lt_or_ge y 2 with hy | hy) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 4 | `max(x, minFac(y)) = max(x, minFac(max(x, minFac(y))))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx <;> rcases Nat.lt_or_ge y 2 with hy | hy) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 5 | `x * minFac(y) = max(x, (x * minFac(y)))` | ❌ | taranmadı |
| 6 | `minFac(x) = minFac(max(x, (x * minFac(x))))` | ❌ | taranmadı |
| 7 | `minFac(x) = minFac(max(minFac(x), (x * x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
