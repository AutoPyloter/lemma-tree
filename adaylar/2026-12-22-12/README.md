# Günlük keşif · 2026-12-22-12

İşlemler: `+ - * %` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 450061407 ham eşit çift → **143 yasa** → 9 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x + (y - (y % z)) = (x + y) - (y % z)` | ❌ | taranmadı |
| 2 | `x - (y - (y % z)) = (x + (y % z)) - y` | ❌ | taranmadı |
| 3 | `x % (x + (x - y)) = x - (y - (y % x))` | ❌ | taranmadı |
| 4 | `x + (x - (y % x)) = (x + x) - (y % x)` | ✅ durum ayrımı | yok |
| 5 | `x % (y - (x - y)) = x % ((y + y) - x)` | ❌ | taranmadı |
| 6 | `(x - (y % x)) % x = ((x * y) - y) % x` | ❌ | taranmadı |
| 7 | `(x - (y + y)) % x = ((x - y) % x) - y` | ❌ | taranmadı |
| 8 | `x - (y + y) = x - (y + (y % x))` | ❌ | taranmadı |
| 9 | `x % y = x % (y + (y - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-22-12 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
