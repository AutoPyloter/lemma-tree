# Günlük keşif · 2026-12-09-sabah2

İşlemler: `- max gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 170590347 ham eşit çift → **107 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, gcd(x, (y - z))) = max(x, (gcd(x, y) - z))` | ❌ | taranmadı |
| 2 | `gcd(x, y) - max(x, z) = gcd(x, (y - z)) - x` | ❌ | taranmadı |
| 3 | `gcd(x, y) - max(x, z) = (gcd(x, y) - x) - z` | ❌ | taranmadı |
| 4 | `x - gcd(x, (1 - y)) = gcd(x, y) - max(y, 1)` | ❌ | taranmadı |
| 5 | `max(x, gcd(y, (1 - x))) = gcd(max(x, y), (1 - x))` | ❌ | taranmadı |
| 6 | `gcd(x, max(1, (x - y))) = gcd(y, max(1, (x - y)))` | ❌ | taranmadı |
| 7 | `1 - (x - (x - y)) = gcd((1 - x), (1 - y))` | ❌ | taranmadı |
| 8 | `max(1, gcd(x, (x - y))) = gcd((x - y), max(x, 1))` | ❌ | taranmadı |
| 9 | `max(1, gcd(x, (1 - y))) = gcd(max(x, 1), (1 - y))` | ❌ | taranmadı |
| 10 | `max((x - y), (y - x)) = gcd((x - y), (y - x))` | ❌ | taranmadı |
| 11 | `gcd((x - y), max(y, 1)) = gcd(max(x, y), max(y, 1))` | ❌ | taranmadı |
| 12 | `max((x - y), (1 - x)) = gcd((x - y), (1 - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-sabah2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
