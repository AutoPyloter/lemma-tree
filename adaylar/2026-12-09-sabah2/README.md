# Günlük keşif · 2026-12-09-sabah2

İşlemler: `- max gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 170590347 ham eşit çift → **107 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, gcd(x, (y - z))) = max(x, (gcd(x, y) - z))` | ✅ omega | yok |
| 2 | `gcd(x, y) - max(x, z) = gcd(x, (y - z)) - x` | ✅ omega | yok |
| 3 | `gcd(x, y) - max(x, z) = (gcd(x, y) - x) - z` | ✅ omega | yok |
| 4 | `x - gcd(x, (1 - y)) = gcd(x, y) - max(y, 1)` | ✅ omega | yok |
| 5 | `max(x, gcd(y, (1 - x))) = gcd(max(x, y), (1 - x))` | ✅ omega | yok |
| 6 | `gcd(x, max(1, (x - y))) = gcd(y, max(1, (x - y)))` | ✅ omega | yok |
| 7 | `1 - (x - (x - y)) = gcd((1 - x), (1 - y))` | ✅ omega | yok |
| 8 | `max(1, gcd(x, (x - y))) = gcd((x - y), max(x, 1))` | ✅ omega | yok |
| 9 | `max(1, gcd(x, (1 - y))) = gcd(max(x, 1), (1 - y))` | ✅ omega | taranmadı |
| 10 | `max((x - y), (y - x)) = gcd((x - y), (y - x))` | ✅ omega | taranmadı |
| 11 | `gcd((x - y), max(y, 1)) = gcd(max(x, y), max(y, 1))` | ✅ omega | taranmadı |
| 12 | `max((x - y), (1 - x)) = gcd((x - y), (1 - x))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-sabah2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
