# Günlük keşif · 2026-12-13-8

İşlemler: `min gcd lcm minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 152235366 ham eşit çift → **91 yasa** → 13 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(gcd(x, min(x, minFac(y)))) = gcd(x, minFac(min(x, minFac(y))))` | ❌ | taranmadı |
| 2 | `minFac(gcd(x, min(y, minFac(x)))) = gcd(minFac(x), min(y, minFac(x)))` | ❌ | taranmadı |
| 3 | `minFac(gcd(x, min(y, minFac(0)))) = gcd(minFac(x), min(y, minFac(0)))` | ❌ | taranmadı |
| 4 | `minFac(min(minFac(x), gcd(x, y))) = min(minFac(x), minFac(gcd(x, y)))` | ❌ | taranmadı |
| 5 | `gcd(x, minFac(lcm(x, y))) = gcd(minFac(x), minFac(lcm(x, y)))` | ❌ | taranmadı |
| 6 | `gcd(x, lcm(y, minFac(x))) = lcm(minFac(x), gcd(x, y))` | ❌ | taranmadı |
| 7 | `min(x, minFac(x)) = gcd(x, min(x, minFac(x)))` | ❌ | taranmadı |
| 8 | `minFac(x) = minFac(gcd(x, lcm(y, minFac(x))))` | ❌ | taranmadı |
| 9 | `minFac(x) = minFac(gcd(x, min(x, minFac(x))))` | ❌ | taranmadı |
| 10 | `minFac(x) = gcd(x, lcm(minFac(x), minFac(0)))` | ❌ | taranmadı |
| 11 | `minFac(x) = gcd(minFac(x), min(x, minFac(x)))` | ❌ | taranmadı |
| 12 | `minFac(x) = lcm(minFac(x), gcd(x, minFac(0)))` | ❌ | taranmadı |
| 13 | `minFac(x) = gcd(minFac(x), lcm(x, y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-13-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
