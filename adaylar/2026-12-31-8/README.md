# Günlük keşif · 2026-12-31-8

İşlemler: `max min % minfac` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 112738840 ham eşit çift → **135 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x % minFac(max(x, y)) = min(x, y) % minFac(y)` | ❌ | taranmadı |
| 2 | `x % minFac(min(x, y)) = max(x, y) % minFac(y)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-31-8 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
