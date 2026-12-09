# Günlük keşif · 2026-12-09-12

İşlemler: `+ max` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 534822949 ham eşit çift → **15 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max((x + x), (y + max(x, z))) = max((y + z), (x + max(x, y)))` | ✅ omega | yok |
| 2 | `max((x + y), (z + max(x, y))) = max((x + z), (y + max(x, z)))` | ✅ omega | yok |
| 3 | `x + max(x, (y + z)) = max(y, (x + max(x, (y + z))))` | ✅ omega | yok |
| 4 | `x + max(y, (x + z)) = max(z, (x + max(y, (x + z))))` | ✅ omega | yok |
| 5 | `x + max(y, (z + z)) = max(z, (x + max(y, (z + z))))` | ✅ omega | yok |
| 6 | `max((x + x), (y + y)) = max((x + x), (y + max(x, y)))` | ✅ omega | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-12 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
