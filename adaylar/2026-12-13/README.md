# Günlük keşif · 2026-12-13

İşlemler: `max gcd %` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 232002186 ham eşit çift → **118 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, max(1, (y % x))) = max(1, (gcd(x, y) % x))` | ❌ | taranmadı |
| 2 | `gcd(x, max(y, 1)) = gcd((x % y), max(y, 1))` | ❌ | taranmadı |
| 3 | `max(x, (1 % y)) = gcd(x, max(x, (1 % y)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-13 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
