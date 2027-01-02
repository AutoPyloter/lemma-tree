# Günlük keşif · 2027-01-02-7

İşlemler: `- %` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 5352788440 ham eşit çift → **427 yasa** → 24 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x - (y - (y % x))) = x % (x - (y - (y % x)))` | ❌ | taranmadı |
| 2 | `x - (x - (y - (y % x))) = (x % (x - y)) - (x - y)` | ❌ | taranmadı |
| 3 | `x - (x % (y - (y % x))) = x % (x % (y - (y % x)))` | ❌ | taranmadı |
| 4 | `x - (x % ((y - x) % x)) = (x % y) - (x % (y % x))` | ❌ | taranmadı |
| 5 | `x - (x % ((y - x) % x)) = (x - (x % (y % x))) % y` | ❌ | taranmadı |
| 6 | `x % (x % ((y - x) % x)) = (x % y) % (x % (y % x))` | ❌ | taranmadı |
| 7 | `x - (y - (x - (x % y))) = x - (y - (x % (y - x)))` | ❌ | taranmadı |
| 8 | `x - (y - (x - (x % y))) = x - ((x % y) - (x - y))` | ❌ | taranmadı |
| 9 | `x - (y - (x - (x % y))) = x % ((x % y) - (x - y))` | ❌ | taranmadı |
| 10 | `x - (y - (x - (x % y))) = (x % (y - x)) - (y - x)` | ❌ | taranmadı |
| 11 | `x % (y - (y % (y % x))) = x % ((y % x) - (y - x))` | ❌ | taranmadı |
| 12 | `x % (y - ((y - x) % x)) = (x % y) % (y - (y % x))` | ❌ | taranmadı |
| 13 | `x % (y % ((y - x) % x)) = (x % y) % (y % (y % x))` | ❌ | taranmadı |
| 14 | `x % (y % ((y - x) % x)) = (x % (y % (y % x))) % y` | ❌ | taranmadı |
| 15 | `x - ((x - (x % y)) % x) = x % ((x - (x % y)) % x)` | ❌ | taranmadı |
| 16 | `(x - y) % (x % (x - y)) = (x - y) % (y % (x - y))` | ❌ | taranmadı |
| 17 | `(x % y) - (x - (x % y)) = (x % y) - ((x - y) % x)` | ❌ | taranmadı |
| 18 | `(x % y) - (x - (x % y)) = (x % y) - ((x % y) % x)` | ❌ | taranmadı |
| 19 | `(x % y) - (x - (x % y)) = (x % y) % ((x % y) % x)` | ❌ | taranmadı |
| 20 | `(x % y) - (x - (x % y)) = (x - ((x - y) % x)) % y` | ❌ | taranmadı |
| 21 | `(x % y) - (x % (x % y)) = (x - (x % (x % y))) % y` | ❌ | taranmadı |
| 22 | `(x % y) - (y % (x % y)) = (x - (y % (x % y))) % y` | ❌ | taranmadı |
| 23 | `(x % y) - (y % (y % x)) = (x - (y % (y % x))) % y` | ❌ | taranmadı |
| 24 | `(x % y) - ((x - y) - y) = (x - ((x - y) - y)) % y` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2027-01-02-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
