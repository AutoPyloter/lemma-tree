# Günlük keşif · 2026-12-10-8

İşlemler: `max * lcm pi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 246570636 ham eşit çift → **48 yasa** → 7 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 3**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, (x * y)) = lcm(x, max(x, (x * y)))` | ✅ EBOB şablonu | yok |
| 2 | `x * π(x) = max(π(x), (x * π(x)))` | ❌ | taranmadı |
| 3 | `x * y = lcm(x, max(y, (x * y)))` | ❌ | taranmadı |
| 4 | `x * y = lcm(max(x, y), (x * y))` | ✅ EBOB şablonu | yok |
| 5 | `x * y = max((x * y), lcm(x, y))` | ✅ durum ayrımı | yok |
| 6 | `x * x = max(π(π(x)), (x * x))` | ❌ | taranmadı |
| 7 | `x * x = max(π(x), (x * x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
