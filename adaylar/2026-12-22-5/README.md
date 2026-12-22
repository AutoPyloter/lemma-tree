# Günlük keşif · 2026-12-22-5

İşlemler: `- gcd minfac` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 70663587 ham eşit çift → **136 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((minFac(gcd(x, y)) - 1)) = minFac((gcd(x, minFac(y)) - 1))` | ❌ | taranmadı |
| 2 | `gcd(x, minFac((1 - y))) = gcd(minFac(x), minFac((1 - y)))` | ❌ | taranmadı |
| 3 | `minFac((minFac(x) - 1)) = minFac((gcd(x, minFac(0)) - 1))` | ❌ | taranmadı |
| 4 | `minFac((minFac(x) - 1)) = gcd(minFac(0), (minFac(x) - 1))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-22-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
