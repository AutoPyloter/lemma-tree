# Günlük keşif · 2026-12-29

İşlemler: `* gcd %` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 510964129 ham eşit çift → **82 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `1 % gcd(x, y) = 1 % gcd(x, (y * y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-29 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
