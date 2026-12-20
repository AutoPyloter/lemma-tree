# Günlük keşif · 2026-12-20-3

İşlemler: `max % minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 28936128 ham eşit çift → **205 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `(x % minFac(y)) % x = max(x, minFac(y)) % minFac(y)` | ❌ | taranmadı |
| 2 | `x % π(x) = x % max(minFac(0), π(x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-20-3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
