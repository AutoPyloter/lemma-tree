# Günlük keşif · 2027-01-01-10

İşlemler: `- %` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 5352788758 ham eşit çift → **429 yasa** → 24 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `(x % y) % ((z - x) % x) = (x % y) % ((z % x) % z)` | ❌ | taranmadı |
| 2 | `(x % y) - ((z % y) - x) = (x - ((z % y) - x)) % y` | ❌ | taranmadı |
| 3 | `(x % y) % ((z % y) - x) = (x % ((z % y) - x)) % y` | ❌ | taranmadı |
| 4 | `(x - (y - z)) % (z - y) = (x % (z - y)) - (y - z)` | ✅ grind | yok |
| 5 | `(x % (y - z)) % (z - y) = (x % (z - y)) % (y - z)` | ✅ grind | yok |
| 6 | `((x - y) % x) - (x - z) = ((z - y) % z) - (z - x)` | ❌ | taranmadı |
| 7 | `((x - y) % z) % (x - y) = (((x - z) % x) - y) % z` | ❌ | taranmadı |
| 8 | `((x - y) % z) - (z - x) = ((x - y) - (z - x)) % z` | ❌ | taranmadı |
| 9 | `((x - y) % z) % (z - x) = ((x - y) % (z - x)) % z` | ❌ | taranmadı |
| 10 | `((x - y) % z) % (z % x) = ((x - y) % (z % x)) % z` | ❌ | taranmadı |
| 11 | `((x % y) - z) - (z - y) = ((x - (z - y)) % y) - z` | ❌ | taranmadı |
| 12 | `((x % y) % z) - (x - y) = ((x % y) - (x - y)) % z` | ❌ | taranmadı |
| 13 | `((x % y) % z) - (x - z) = ((x % y) - (x - z)) % z` | ❌ | taranmadı |
| 14 | `((x % y) % z) - (z - x) = ((x % y) - (z - x)) % z` | ❌ | taranmadı |
| 15 | `((x % y) % z) % (z - x) = ((x % y) % (z - x)) % z` | ❌ | taranmadı |
| 16 | `((x % y) % z) % (z - y) = ((x % y) % (z - y)) % z` | ❌ | taranmadı |
| 17 | `(x % (y - (z % y))) - z = ((x % (y - z)) % y) - z` | ❌ | taranmadı |
| 18 | `((x - y) % (y - z)) - y = ((x % (y - z)) - y) - y` | ❌ | taranmadı |
| 19 | `((x - y) % (z - y)) - z = ((x % (z - y)) - y) - z` | ❌ | taranmadı |
| 20 | `((x - y) % (z % y)) - y = ((x % (z % y)) - y) - y` | ❌ | taranmadı |
| 21 | `((x % y) % (z - y)) - z = ((x % (z - y)) % y) - z` | ❌ | taranmadı |
| 22 | `(((x - y) - y) - z) % x = (((x - y) - z) % x) - y` | ❌ | taranmadı |
| 23 | `x % (x - (y % (y - x))) = y % (y - (x % (x - y)))` | ❌ | taranmadı |
| 24 | `x % (x - (y % (y - x))) = (x % (x - y)) % (y - x)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2027-01-01-10 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
