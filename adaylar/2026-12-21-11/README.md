# Günlük keşif · 2026-12-21-11

İşlemler: `max min * minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 146369781 ham eşit çift → **68 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(min(x, minFac((x * y)))) = minFac((x * min(x, minFac(y))))` | ❌ | taranmadı |
| 2 | `minFac((x * y)) = minFac((x * min(y, minFac(y))))` | ❌ | taranmadı |
| 3 | `minFac(x) = minFac((x * min(x, minFac(x))))` | ❌ | taranmadı |
| 4 | `minFac(x) = minFac(min(minFac(x), (x * x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-21-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
