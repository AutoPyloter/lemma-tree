# Günlük keşif · 2026-12-30-2

İşlemler: `+ max * lcm` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 249079407 ham eşit çift → **38 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * lcm(y, (x + y)) = y * lcm(x, (x + y))` | ❌ | taranmadı |
| 2 | `x * lcm(y, (x + y)) = (x + y) * lcm(x, y)` | ❌ | taranmadı |
| 3 | `x + (x * y) = lcm(x, (x + (x * y)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-30-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
