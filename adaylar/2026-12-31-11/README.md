# Günlük keşif · 2026-12-31-11

İşlemler: `- * gcd pi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 180605946 ham eşit çift → **83 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - π((x * x)) = x - (x * π(x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-31-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
