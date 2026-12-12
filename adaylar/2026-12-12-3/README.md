# Günlük keşif · 2026-12-12-3

İşlemler: `lcm % pi` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 331066860 ham eşit çift → **75 yasa** → 16 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `π((x % lcm(x, y))) = π(x) % π(lcm(x, y))` | ❌ | taranmadı |
| 2 | `π(((x % y) % x)) = π((x % y)) % π(x)` | ❌ | taranmadı |
| 3 | `π(π((x % y))) = π(π((x % y))) % x` | ❌ | taranmadı |
| 4 | `π(π((x % y))) = π(π((x % y))) % y` | ❌ | taranmadı |
| 5 | `π((π(x) % y)) = π((π(x) % y)) % x` | ❌ | taranmadı |
| 6 | `π(π(x)) % y = (π(π(x)) % y) % x` | ❌ | taranmadı |
| 7 | `π(π(π(π(x)))) = π(π(π(π(x)))) % x` | ❌ | taranmadı |
| 8 | `π((x % y)) = π((x % y)) % x` | ❌ | taranmadı |
| 9 | `π((x % y)) = π((x % y)) % y` | ❌ | taranmadı |
| 10 | `π(x) % y = (π(x) % y) % x` | ❌ | taranmadı |
| 11 | `π(π(x)) = π(π(x)) % lcm(x, y)` | ❌ | taranmadı |
| 12 | `π(π(π(x))) = π(π(π(x))) % x` | ❌ | taranmadı |
| 13 | `π(π(x)) = lcm(π(π(x)), (1 % x))` | ❌ | taranmadı |
| 14 | `π(x) = π(x) % lcm(x, y)` | ❌ | taranmadı |
| 15 | `π(π(x)) = π(π(x)) % x` | ❌ | taranmadı |
| 16 | `π(x) = lcm(π(x), (1 % x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-12-3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
