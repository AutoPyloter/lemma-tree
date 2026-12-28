# Günlük keşif · 2026-12-28-8

İşlemler: `- min lcm %` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 1055881094 ham eşit çift → **153 yasa** → 16 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - lcm(x, (x - y)) = min(x, (y - (y % x)))` | ❌ | taranmadı |
| 2 | `min(x, lcm(x, (x - y))) = x - (y - (y % x))` | ❌ | taranmadı |
| 3 | `x - lcm(x, (y - x)) = x - (min(x, y) % y)` | ❌ | taranmadı |
| 4 | `x - lcm(x, (y - x)) = x % (min(x, y) % y)` | ❌ | taranmadı |
| 5 | `x - (y % min(x, y)) = x - ((y % x) % y)` | ❌ | taranmadı |
| 6 | `(x % y) - z = (x % y) - min(x, z)` | ❌ | taranmadı |
| 7 | `x % (x - y) = min(x, (y % (x - y)))` | ❌ | taranmadı |
| 8 | `x % (x - y) = min(x, y) % (x - y)` | ❌ | taranmadı |
| 9 | `x % min(x, y) = (x - y) % min(x, y)` | ❌ | taranmadı |
| 10 | `x % min(x, y) = min((x - y), (x % y))` | ❌ | taranmadı |
| 11 | `x % min(x, y) = (x - y) % (y % x)` | ❌ | taranmadı |
| 12 | `min(x, (y - x)) = min((x % y), (y - x))` | ✅ durum ayrımı | yok |
| 13 | `min(x, y) % x = min(y, lcm(x, (x - y)))` | ❌ | taranmadı |
| 14 | `min(x, y) % x = min(y, lcm(y, (x - y)))` | ❌ | taranmadı |
| 15 | `min(x, y) % x = (y % x) - (y - x)` | ❌ | taranmadı |
| 16 | `x % min(x, y) = (x - y) % y` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-28-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
