# Günlük keşif · 2026-12-09-gece9

İşlemler: `+ max gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 116980060 ham eşit çift → **46 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 4**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x + max(x, gcd(x, y)) = max((x + x), gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 2 | `x + max(1, gcd(x, y)) = max(1, (x + gcd(x, y)))` | ✅ min/max açılımı | taranmadı |
| 3 | `gcd(x, max(x, (1 + 1))) = max(x, gcd(x, (1 + 1)))` | ✅ min/max açılımı | taranmadı |
| 4 | `gcd(x, (y + 1)) = max(1, gcd(x, (y + 1)))` | ✅ durum ayrımı | yok |
| 5 | `gcd(x, max(y, 1)) = max(1, gcd(x, max(y, 1)))` | ✅ min/max açılımı | taranmadı |
| 6 | `gcd(x, max(y, 1)) = gcd((x + y), max(y, 1))` | ✅ min/max açılımı | taranmadı |
| 7 | `max(1, gcd(x, y)) = gcd(x, max(1, (x + y)))` | ✅ min/max açılımı | taranmadı |
| 8 | `max(1, gcd(x, y)) = gcd(x, max(1, gcd(x, y)))` | ✅ min/max açılımı | taranmadı |
| 9 | `x + y = max((x + y), gcd(x, y))` | ✅ min/max açılımı | taranmadı |
| 10 | `max(x, y) = max(x, gcd(y, max(x, y)))` | ✅ omega | yok |
| 11 | `max(x, y) = max(x, max(y, gcd(x, y)))` | ✅ omega | yok |
| 12 | `gcd(x, y) = gcd(x, gcd(y, max(x, y)))` | ✅ grind | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
