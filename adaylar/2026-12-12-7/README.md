# Günlük keşif · 2026-12-12-7

İşlemler: `max * gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 188147763 ham eşit çift → **34 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, 1) = gcd(x, max(x, 1))` | ✅ EBOB şablonu | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-12-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
