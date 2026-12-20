# Günlük keşif · 2026-12-20-8

İşlemler: `+ gcd minfac` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 62229846 ham eşit çift → **44 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((1 + minFac(gcd(x, y)))) = minFac((1 + gcd(x, minFac(y))))` | ❌ | taranmadı |
| 2 | `gcd(x, (1 + minFac(x))) = minFac(gcd(x, (1 + minFac(x))))` | ❌ | taranmadı |
| 3 | `gcd(x, (1 + minFac(x))) = gcd(x, minFac((1 + minFac(x))))` | ❌ | taranmadı |
| 4 | `minFac((1 + minFac(x))) = 1 + gcd(x, minFac(0))` | ❌ | taranmadı |
| 5 | `minFac(x) = gcd(minFac(x), (x + x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-20-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
