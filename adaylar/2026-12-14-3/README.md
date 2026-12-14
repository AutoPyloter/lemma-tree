# Günlük keşif · 2026-12-14-3

İşlemler: `* lcm minfac` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 48872113 ham eşit çift → **25 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(x) * lcm(x, minFac(y)) = lcm(minFac(y), (x * minFac(x)))` | ❌ | taranmadı |
| 2 | `x * lcm(minFac(x), minFac(0)) = minFac(x) * lcm(x, minFac(0))` | ❌ | taranmadı |
| 3 | `x * lcm(x, minFac(y)) = lcm(minFac(y), (x * x))` | ❌ | taranmadı |
| 4 | `x * y = lcm(minFac(x), (x * y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-14-3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
