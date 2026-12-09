# Günlük keşif · 2026-12-09-colab1

İşlemler: `min gcd` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 2358137632 ham eşit çift → **23 yasa** → 11 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, gcd(x, gcd(y, min(x, z)))) = gcd(min(x, z), min(x, gcd(x, y)))` | ❌ | taranmadı |
| 2 | `gcd(x, min(x, min(y, gcd(x, z)))) = min(x, gcd(x, min(y, gcd(x, z))))` | ❌ | taranmadı |
| 3 | `min(x, gcd(x, gcd(y, z))) = min(x, gcd(y, min(x, gcd(x, z))))` | ❌ | taranmadı |
| 4 | `gcd(x, min(y, gcd(y, z))) = gcd(x, min(y, gcd(x, gcd(y, z))))` | ❌ | taranmadı |
| 5 | `gcd(min(x, y), min(x, z)) = min(x, gcd(min(x, y), min(x, z)))` | ❌ | taranmadı |
| 6 | `min(gcd(x, y), gcd(x, z)) = gcd(x, min(gcd(x, y), gcd(x, z)))` | ✅ grind | yok |
| 7 | `gcd(x, min(x, y)) = gcd(x, min(y, gcd(x, min(x, y))))` | ✅ grind | yok |
| 8 | `min(x, gcd(x, y)) = gcd(x, min(x, gcd(y, min(x, y))))` | ❌ | taranmadı |
| 9 | `min(x, gcd(x, y)) = gcd(x, min(x, min(y, gcd(x, y))))` | ❌ | taranmadı |
| 10 | `min(x, gcd(x, y)) = gcd(min(x, y), min(x, gcd(x, y)))` | ❌ | taranmadı |
| 11 | `min(x, gcd(x, y)) = min(gcd(x, y), gcd(x, min(x, y)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-colab1 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
