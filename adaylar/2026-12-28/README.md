# Günlük keşif · 2026-12-28

İşlemler: `+ max min lcm` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 281262399 ham eşit çift → **54 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `lcm(x, max(x, y)) = max(x, lcm(y, min(x, y)))` | ✅ durum ayrımı | yok |
| 2 | `lcm(x, y) = lcm(max(x, y), min(x, y))` | ✅ grind | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-28 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
