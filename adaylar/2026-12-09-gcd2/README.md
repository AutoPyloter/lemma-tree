# Günlük keşif · 2026-12-09-gcd2

İşlemler: `+ - gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 144053578 ham eşit çift → **92 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, y) - (x + z) = gcd(x, (y - z)) - x` | ❌ | taranmadı |
| 2 | `x - gcd(x, (x - y)) = x - gcd(y, (x - y))` | ❌ | taranmadı |
| 3 | `x + (x - gcd(x, y)) = (x + x) - gcd(x, y)` | ❌ | taranmadı |
| 4 | `x - (x - gcd(x, y)) = gcd(x, (x - gcd(x, y)))` | ❌ | taranmadı |
| 5 | `x - gcd(x, (1 - y)) = gcd(x, y) - (y + 1)` | ❌ | taranmadı |
| 6 | `gcd(x, (y + (1 - x))) = gcd(x, y) + (1 - x)` | ❌ | taranmadı |
| 7 | `x + (y - (1 - x)) = (x + y) - (1 - x)` | ✅ omega | yok |
| 8 | `gcd(x, (y - (1 - x))) = gcd(x, y) - (1 - x)` | ✅ durum ayrımı | taranmadı |
| 9 | `x + gcd(y, (1 - x)) = gcd((x + y), (1 - x))` | ❌ | taranmadı |
| 10 | `x + (1 - (x + y)) = gcd(x, (1 - (x + y)))` | ❌ | taranmadı |
| 11 | `x + ((x + y) - 1) = (x + (x + y)) - 1` | ✅ omega | yok |
| 12 | `x + (gcd(x, y) - x) = gcd(x, (gcd(x, y) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gcd2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
