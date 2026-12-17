# Günlük keşif · 2026-12-17-9

İşlemler: `- % phi` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 37622667 ham eşit çift → **92 yasa** → 13 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - ((y - x) % x) = x - ((y % x) % y)` | ❌ | taranmadı |
| 2 | `x % ((y - x) % x) = x % ((y % x) % y)` | ❌ | taranmadı |
| 3 | `(x % y) - (y - x) = (x - (y - x)) % y` | ❌ | taranmadı |
| 4 | `(x % y) % (y - x) = (x % (y - x)) % y` | ❌ | taranmadı |
| 5 | `x % (x - φ(x)) = φ(x) % (x - φ(x))` | ❌ | taranmadı |
| 6 | `(x - y) - y = (x - y) - (y % x)` | ❌ | taranmadı |
| 7 | `(x - y) % y = x % (x - (x - y))` | ❌ | taranmadı |
| 8 | `(x - y) % y = (x - y) % (y % x)` | ❌ | taranmadı |
| 9 | `(x % y) % x = ((x - y) % x) % y` | ❌ | taranmadı |
| 10 | `(x % y) % x = ((x - y) % y) % x` | ❌ | taranmadı |
| 11 | `x % φ(x) = (x - φ(x)) % φ(x)` | ❌ | taranmadı |
| 12 | `x - y = (x % (y - x)) - y` | ❌ | taranmadı |
| 13 | `x % y = x % (x - (x % y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
