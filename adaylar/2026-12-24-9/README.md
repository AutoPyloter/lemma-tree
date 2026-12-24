# Günlük keşif · 2026-12-24-9

İşlemler: `* lcm minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 254737898 ham eşit çift → **45 yasa** → 11 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((x * (y * π(z)))) = minFac((x * lcm(y, π(z))))` | ❌ | taranmadı |
| 2 | `x * π(minFac((x * y))) = lcm(x, π(minFac((x * y))))` | ❌ | taranmadı |
| 3 | `lcm(x, (y * π(minFac(x)))) = π(minFac(x)) * lcm(x, y)` | ❌ | taranmadı |
| 4 | `x * lcm(y, π(minFac(x))) = lcm(π(minFac(x)), (x * y))` | ❌ | taranmadı |
| 5 | `x * π(minFac(π(minFac(x)))) = lcm(x, π(minFac(π(minFac(x)))))` | ❌ | taranmadı |
| 6 | `x * π(π(π(minFac(x)))) = lcm(x, π(π(π(minFac(x)))))` | ❌ | taranmadı |
| 7 | `minFac(x) * minFac(π(minFac(x))) = lcm(minFac(x), minFac(π(minFac(x))))` | ❌ | taranmadı |
| 8 | `minFac(x) * π(π(minFac(x))) = lcm(minFac(x), π(π(minFac(x))))` | ❌ | taranmadı |
| 9 | `x * minFac(π(minFac(x))) = lcm(x, minFac(π(minFac(x))))` | ❌ | taranmadı |
| 10 | `x * π(π(minFac(x))) = lcm(x, π(π(minFac(x))))` | ❌ | taranmadı |
| 11 | `x * π(minFac(x)) = lcm(x, π(minFac(x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-24-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
