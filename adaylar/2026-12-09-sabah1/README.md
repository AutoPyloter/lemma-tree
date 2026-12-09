# Günlük keşif · 2026-12-09-sabah1

İşlemler: `+ min gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 164582848 ham eşit çift → **41 yasa** → 10 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 10**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, 1) = min(1, (x + min(x, y)))` | ✅ omega | yok |
| 2 | `min(x, 1) = gcd(min(x, y), min(x, 1))` | ✅ durum ayrımı | yok |
| 3 | `min(x, 1) = gcd((x + x), min(x, 1))` | ✅ EBOB şablonu | yok |
| 4 | `1 = gcd(x, gcd(y, (x + 1)))` | ✅ omega | yok |
| 5 | `1 = min(1, gcd(x, (y + 1)))` | ✅ EBOB şablonu | yok |
| 6 | `1 = gcd(gcd(x, y), (x + 1))` | ✅ omega | yok |
| 7 | `min(x, 1) = gcd(x, min(x, 1))` | ✅ EBOB şablonu | yok |
| 8 | `min(x, 1) = min(1, (x + x))` | ✅ omega | yok |
| 9 | `1 = gcd(x, (1 + (x + x)))` | ✅ gcd simp | yok |
| 10 | `1 = gcd((x + 1), min(x, 1))` | ✅ EBOB şablonu | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-sabah1 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
