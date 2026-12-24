# Günlük keşif · 2026-12-24-2

İşlemler: `max gcd minfac` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 4084332 ham eşit çift → **36 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(gcd(x, max(x, minFac(y)))) = gcd(x, minFac(max(x, minFac(y))))` | ❌ | taranmadı |
| 2 | `minFac(max(minFac(x), gcd(x, y))) = max(minFac(x), minFac(gcd(x, y)))` | ❌ | taranmadı |
| 3 | `minFac(x) = gcd(x, max(minFac(x), minFac(0)))` | ❌ | taranmadı |
| 4 | `minFac(x) = gcd(minFac(x), max(x, minFac(x)))` | ❌ | taranmadı |
| 5 | `minFac(x) = gcd(minFac(x), max(x, minFac(0)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-24-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
