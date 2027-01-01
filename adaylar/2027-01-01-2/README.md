# Günlük keşif · 2027-01-01-2

İşlemler: `+ % minfac` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 5084072 ham eşit çift → **53 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((x + (minFac(x) % x))) = minFac((x % (minFac(x) % x)))` | ❌ | taranmadı |
| 2 | `x % minFac(y) = (x + y) % minFac(y)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2027-01-01-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
