# Günlük keşif · 2026-12-09-gcd3

İşlemler: `max min gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 205334706 ham eşit çift → **66 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, gcd(x, min(y, z))) = max(x, min(y, gcd(x, z)))` | ❌ | taranmadı |
| 2 | `min(1, max(x, max(y, z))) = min(1, max(x, gcd(y, z)))` | ✅ EBOB şablonu | taranmadı |
| 3 | `gcd(x, max(x, max(y, 1))) = max(1, gcd(x, max(x, y)))` | ❌ | taranmadı |
| 4 | `max(x, gcd(x, max(y, 1))) = max(x, max(1, gcd(x, y)))` | ❌ | taranmadı |
| 5 | `gcd(x, min(x, min(y, 1))) = min(x, gcd(x, min(y, 1)))` | ❌ | taranmadı |
| 6 | `gcd(x, max(y, min(x, 1))) = min(gcd(x, y), max(y, 1))` | ❌ | taranmadı |
| 7 | `max(1, gcd(x, min(x, y))) = gcd(min(x, y), max(x, 1))` | ❌ | taranmadı |
| 8 | `max(1, gcd(x, min(y, 1))) = gcd(max(x, 1), min(y, 1))` | ❌ | taranmadı |
| 9 | `gcd(x, min(x, y)) = min(x, gcd(x, min(x, y)))` | ❌ | taranmadı |
| 10 | `gcd(x, min(x, y)) = min(x, gcd(y, max(x, y)))` | ❌ | taranmadı |
| 11 | `max(x, gcd(x, y)) = max(x, gcd(x, max(x, y)))` | ❌ | taranmadı |
| 12 | `max(x, gcd(x, y)) = gcd(x, max(x, gcd(x, y)))` | ✅ grind | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gcd3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
