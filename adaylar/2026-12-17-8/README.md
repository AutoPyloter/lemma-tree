# Günlük keşif · 2026-12-17-8

İşlemler: `- gcd lcm minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 115869353 ham eşit çift → **133 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, (x - y)) = gcd(x, lcm(y, (x - y)))` | ❌ | taranmadı |
| 2 | `gcd(x, (y - x)) = gcd(x, lcm(y, (y - x)))` | ❌ | taranmadı |
| 3 | `x - minFac(x) = lcm(minFac(x), (x - minFac(x)))` | ❌ | taranmadı |
| 4 | `x - minFac(x) = lcm(minFac(0), (x - minFac(x)))` | ❌ | taranmadı |
| 5 | `x - y = lcm((x - y), gcd(x, y))` | ❌ | taranmadı |
| 6 | `minFac(x) = minFac((lcm(x, minFac(0)) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
