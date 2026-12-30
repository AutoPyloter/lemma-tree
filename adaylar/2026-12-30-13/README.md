# Günlük keşif · 2026-12-30-13

İşlemler: `+ min %` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 356087240 ham eşit çift → **131 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x % min(x, (y + 1)) = (x % (y + 1)) % x` | ❌ | taranmadı |
| 2 | `x % (y + 1) = x % (1 + min(x, y))` | ❌ | taranmadı |
| 3 | `x % y = x % min(y, (x + 1))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-30-13 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
