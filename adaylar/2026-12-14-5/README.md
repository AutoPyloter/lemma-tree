# Günlük keşif · 2026-12-14-5

İşlemler: `max %` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 1482911659 ham eşit çift → **144 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `((x % y) % z) % (z % x) = ((x % y) % (z % x)) % z` | ❌ | taranmadı |
| 2 | `(x % y) % (y % z) = (x % y) % ((y % z) % y)` | ❌ | taranmadı |
| 3 | `(x % y) % (z % y) = ((x % y) % z) % (z % y)` | ❌ | taranmadı |
| 4 | `(x % (y % z)) % y = (x % ((y % z) % y)) % y` | ❌ | taranmadı |
| 5 | `(x % (y % z)) % z = ((x % (y % z)) % y) % z` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-14-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
