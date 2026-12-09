# Günlük keşif · 2026-12-09-6

İşlemler: `+ max min gcd` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 124255191 ham eşit çift → **41 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min((x + y), gcd(x, z)) = min(max(x, y), gcd(x, z))` | ❌ | taranmadı |
| 2 | `max(x, gcd(x, y)) = max(x, gcd(y, min(x, y)))` | ❌ | taranmadı |
| 3 | `max(x, gcd(x, y)) = max(x, min(y, gcd(x, y)))` | ❌ | taranmadı |
| 4 | `gcd(x, y) = gcd((x + y), max(x, y))` | ✅ EBOB şablonu | yok |
| 5 | `gcd(x, y) = min(max(x, y), gcd(x, y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-6 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
