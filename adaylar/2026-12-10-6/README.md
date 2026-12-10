# Günlük keşif · 2026-12-10-6

İşlemler: `+ min %` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 66662775 ham eşit çift → **52 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (y + y)) = min(x, (y + (y % x)))` | ❌ | taranmadı |
| 2 | `x % (y + y) = x % (y + min(x, y))` | ❌ | taranmadı |
| 3 | `x % y = min((x % y), (x + z))` | ❌ | taranmadı |
| 4 | `min(x, y) = min(x, y) % (x + x)` | ❌ | taranmadı |
| 5 | `min(x, y) = min(x, y) % (x + y)` | ❌ | taranmadı |
| 6 | `x % y = x % min(y, (x + x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-10-6 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
