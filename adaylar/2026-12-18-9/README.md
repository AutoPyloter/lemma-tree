# Günlük keşif · 2026-12-18-9

İşlemler: `- * gcd lcm` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 568570852 ham eşit çift → **92 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x * (y - x)) = x - lcm(y, (y - x))` | ❌ | taranmadı |
| 2 | `x * lcm(y, (x - y)) = y * lcm(x, (x - y))` | ❌ | taranmadı |
| 3 | `x * lcm(y, (x - y)) = (x - y) * lcm(x, y)` | ❌ | taranmadı |
| 4 | `(x * y) - x = lcm(x, ((x * y) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-18-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
