# Günlük keşif · 2026-12-15-9

İşlemler: `+ min lcm minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 146003621 ham eşit çift → **73 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x + minFac(x) = lcm(minFac(x), (x + minFac(x)))` | ❌ | taranmadı |
| 2 | `x + minFac(x) = lcm(minFac(0), (x + minFac(x)))` | ❌ | taranmadı |
| 3 | `x + x = lcm(minFac(x), (x + x))` | ❌ | taranmadı |
| 4 | `x + x = lcm(minFac(0), (x + x))` | ✅ durum ayrımı | yok |
| 5 | `minFac(x) = minFac(min(minFac(x), (x + x)))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-15-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
