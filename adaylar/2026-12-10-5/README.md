# Günlük keşif · 2026-12-10-5

İşlemler: `lcm % phi` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 286874889 ham eşit çift → **73 yasa** → 9 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x % (y % lcm(x, y)) = x % lcm(y, (y % x))` | ❌ | taranmadı |
| 2 | `1 % φ(lcm(x, y)) = 1 % lcm(φ(x), φ(y))` | ❌ | taranmadı |
| 3 | `φ(φ((x % y))) = φ(φ((x % y))) % y` | ❌ | taranmadı |
| 4 | `φ((x % φ(y))) = φ((x % φ(y))) % y` | ❌ | taranmadı |
| 5 | `x % φ(φ(y)) = (x % φ(φ(y))) % y` | ❌ | taranmadı |
| 6 | `x % lcm(x, y) = lcm(x, (x % lcm(x, y)))` | ❌ | taranmadı |
| 7 | `φ(x) % x = lcm(φ(x), (φ(x) % x))` | ❌ | taranmadı |
| 8 | `x % φ(y) = (x % φ(y)) % y` | ❌ | taranmadı |
| 9 | `x % y = lcm((x % y), (1 % y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
