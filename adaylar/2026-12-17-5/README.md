# Günlük keşif · 2026-12-17-5

İşlemler: `+ - * gcd` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 217740828 ham eşit çift → **67 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * x = x + ((x * x) - x)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
