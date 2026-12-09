# Günlük keşif · 2026-12-09-11

İşlemler: `+ min` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 2374637797 ham eşit çift → **16 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min((x + x), (y + min(x, z))) = min((y + z), (x + min(x, y)))` | ✅ omega | yok |
| 2 | `min((x + y), (z + min(x, y))) = min((x + z), (y + min(x, z)))` | ✅ omega | yok |
| 3 | `min((x + x), (y + y)) = min((x + x), (y + min(x, y)))` | ✅ omega | yok |
| 4 | `min(x, (y + y)) = min(x, (y + min(y, (x + z))))` | ✅ omega | yok |
| 5 | `min(x, (y + z)) = min(x, (y + min(z, (x + x))))` | ✅ omega | yok |
| 6 | `min(x, (y + z)) = min(x, (y + min(z, (x + y))))` | ✅ omega | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
