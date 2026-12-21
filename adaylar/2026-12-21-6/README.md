# Günlük keşif · 2026-12-21-6

İşlemler: `- lcm % pi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 404158803 ham eşit çift → **136 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (y % lcm(x, y)) = x - lcm(y, (y % x))` | ❌ | taranmadı |
| 2 | `lcm(x, ((y - x) % x)) = lcm(x, ((y % x) % y))` | ❌ | taranmadı |
| 3 | `(x - (y % x)) % x = (lcm(x, y) - y) % x` | ❌ | taranmadı |
| 4 | `x - (x % y) = lcm(y, (x - (x % y)))` | ❌ | taranmadı |
| 5 | `lcm(x, (y - x)) = lcm((x % y), (y - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-21-6 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
