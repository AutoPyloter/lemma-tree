# Günlük keşif · 2026-12-31-12

İşlemler: `- * lcm` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 985373463 ham eşit çift → **108 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `lcm(x, (y * (x - 1))) = lcm(x, y) * (x - 1)` | ❌ | taranmadı |
| 2 | `x * lcm(y, (x - 1)) = lcm((x * y), (x - 1))` | ❌ | taranmadı |
| 3 | `x * ((x * y) - 1) = lcm(x, ((x * y) - 1))` | ❌ | taranmadı |
| 4 | `x * (lcm(x, y) - 1) = lcm(x, (lcm(x, y) - 1))` | ❌ | taranmadı |
| 5 | `x * (x - 1) = lcm(x, (x - 1))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-31-12 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
