# Günlük keşif · 2026-12-11

İşlemler: `- * gcd minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 106319102 ham eşit çift → **133 yasa** → 11 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 3**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(gcd(x, (minFac(x) - y))) = gcd(minFac(x), (minFac(x) - y))` | ❌ | taranmadı |
| 2 | `gcd(x, (x - y)) = gcd(x, (x - (x - y)))` | ✅ gcd simp | yok |
| 3 | `(x - y) - y = x - (y * minFac(0))` | ✅ durum ayrımı | yok |
| 4 | `x - y = gcd(x, (y - x)) - y` | ❌ | taranmadı |
| 5 | `gcd(x, y) = gcd(x, gcd(y, (x - y)))` | ❌ | taranmadı |
| 6 | `minFac(x) = minFac((x - (x - minFac(x))))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 7 | `minFac(x) = minFac(gcd(x, (x - minFac(x))))` | ❌ | taranmadı |
| 8 | `minFac(x) = minFac(gcd(x, (minFac(x) - x)))` | ❌ | taranmadı |
| 9 | `minFac(x) = gcd(minFac(x), (x - minFac(x)))` | ❌ | taranmadı |
| 10 | `minFac(x) = gcd(minFac(x), (minFac(x) - x))` | ❌ | taranmadı |
| 11 | `minFac(x) = gcd(minFac(x), (minFac(0) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
