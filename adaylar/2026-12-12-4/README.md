# Günlük keşif · 2026-12-12-4

İşlemler: `max min phi minfac` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 51731504 ham eşit çift → **148 yasa** → 11 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(min(x, max(y, minFac(x)))) = minFac(max(minFac(x), min(x, y)))` | ✅ (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx <;> rcases Nat.lt_or_ge y 2 with hy | hy) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left])) | yok |
| 2 | `max(x, φ(max(y, minFac(x)))) = max(x, φ(max(y, minFac(y))))` | ❌ | taranmadı |
| 3 | `φ(φ(φ(max(x, minFac(x))))) = φ(max(minFac(0), φ(φ(x))))` | ❌ | taranmadı |
| 4 | `φ(max(minFac(x), minFac(y))) = max(φ(minFac(x)), φ(minFac(y)))` | ❌ | taranmadı |
| 5 | `max(x, minFac(max(x, y))) = max(x, minFac(max(y, φ(x))))` | ❌ | taranmadı |
| 6 | `φ(max(φ(x), minFac(x))) = max(φ(φ(x)), φ(minFac(x)))` | ❌ | taranmadı |
| 7 | `max(x, φ(minFac(y))) = max(x, φ(minFac(max(x, y))))` | ❌ | taranmadı |
| 8 | `φ(φ(minFac(x))) = φ(max(minFac(0), φ(minFac(x))))` | ❌ | taranmadı |
| 9 | `φ(minFac(x)) = φ(minFac(max(x, φ(minFac(x)))))` | ❌ | taranmadı |
| 10 | `minFac(x) = minFac(max(x, minFac(φ(φ(x)))))` | ❌ | taranmadı |
| 11 | `minFac(x) = minFac(max(x, minFac(φ(x))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-12-4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
