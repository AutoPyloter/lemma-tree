# Günlük keşif · 2026-12-17-3

İşlemler: `- %` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 5352788750 ham eşit çift → **430 yasa** → 24 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x - ((y % x) - z)) = (x - z) - (x - (y % x))` | ✅ durum ayrımı | yok |
| 2 | `x % (y - ((y - x) - z)) = (x - ((y % z) - z)) % y` | ❌ | taranmadı |
| 3 | `x % (y - ((y % z) % y)) = (x % (y - (y % z))) % y` | ❌ | taranmadı |
| 4 | `x - (y - ((z - x) % x)) = x - (y - ((z % x) % z))` | ❌ | taranmadı |
| 5 | `x % (y - ((z - x) % x)) = x % (y - ((z % x) % z))` | ❌ | taranmadı |
| 6 | `x - (y % ((z - x) % x)) = x - (y % ((z % x) % z))` | ❌ | taranmadı |
| 7 | `x % (y % ((z - x) % x)) = x % (y % ((z % x) % z))` | ❌ | taranmadı |
| 8 | `x - (((y - x) % x) - z) = x - (((y % x) % y) - z)` | ❌ | taranmadı |
| 9 | `x % (((y - x) % x) - z) = x % (((y % x) % y) - z)` | ❌ | taranmadı |
| 10 | `x - (((y - x) % x) % z) = x - (((y % x) % y) % z)` | ❌ | taranmadı |
| 11 | `x % (((y - x) % x) % z) = x % (((y % x) % y) % z)` | ❌ | taranmadı |
| 12 | `(x - y) % ((z - x) % x) = (x - y) % ((z % x) % z)` | ❌ | taranmadı |
| 13 | `(x - y) % ((z % y) - x) = (x % ((z % y) - x)) - y` | ❌ | taranmadı |
| 14 | `(x % y) - (x % (x - z)) = (x % y) - (z % (x - z))` | ❌ | taranmadı |
| 15 | `(x % y) - (x - (x % z)) = (x % z) - (x - (x % y))` | ❌ | taranmadı |
| 16 | `(x % y) - (z - (z % x)) = (x - (z - (z % x))) % y` | ❌ | taranmadı |
| 17 | `(x % y) - ((x % y) % z) = (x - ((x % y) % z)) % y` | ❌ | taranmadı |
| 18 | `(x % y) - ((y - x) - z) = (x - ((y - x) - z)) % y` | ❌ | taranmadı |
| 19 | `(x % y) % ((y - x) - z) = (x % ((y - x) - z)) % y` | ❌ | taranmadı |
| 20 | `(x % y) - ((y - x) % z) = (x - ((y - x) % z)) % y` | ❌ | taranmadı |
| 21 | `(x % y) % ((y - x) % z) = (x % ((y - x) % z)) % y` | ❌ | taranmadı |
| 22 | `(x % y) - ((y % z) - x) = (x - ((y % z) - x)) % y` | ❌ | taranmadı |
| 23 | `(x % y) % ((y % z) - x) = (x % ((y % z) - x)) % y` | ❌ | taranmadı |
| 24 | `(x % y) - ((z - x) % x) = (x % y) - ((z % x) % z)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
