# Günlük keşif · 2026-12-09-7

İşlemler: `max gcd %` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 27938244 ham eşit çift → **49 yasa** → 11 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, gcd(x, (y % z))) = max(x, (y % gcd(x, z)))` | ❌ | taranmadı |
| 2 | `max(x, gcd(x, (y % z))) = max(x, (gcd(x, y) % z))` | ❌ | taranmadı |
| 3 | `max(x, gcd(x, (y % z))) = max(x, ((y % x) % z))` | ❌ | taranmadı |
| 4 | `max(x, gcd(y, (x % z))) = max(x, (y % (x % z)))` | ❌ | taranmadı |
| 5 | `x % max(y, gcd(y, z)) = (x % y) % max(y, z)` | ❌ | taranmadı |
| 6 | `x % max(x, y) = x % gcd(y, max(x, y))` | ❌ | taranmadı |
| 7 | `max(x, gcd(x, y)) = max(x, (y % (x % y)))` | ❌ | taranmadı |
| 8 | `gcd(x, (x % y)) = gcd(x, (max(x, y) % y))` | ❌ | taranmadı |
| 9 | `max(x, gcd(x, y)) = max(x, (y % x))` | ❌ | taranmadı |
| 10 | `x % y = max(x, gcd(x, y)) % y` | ❌ | taranmadı |
| 11 | `x % y = (x % y) % y` | ✅ grind | var: exact Eq.symm (Nat.mod_mod x y) |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
