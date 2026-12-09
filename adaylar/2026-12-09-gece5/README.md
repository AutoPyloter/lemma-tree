# Günlük keşif · 2026-12-09-gece5

İşlemler: `+ max min *` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 267928035 ham eşit çift → **65 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 6**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (x * (y + z))) = min(x, (x * max(y, z)))` | ✅ durum ayrımı | yok |
| 2 | `min(x, (y + (x * z))) = min(x, max(y, (x * z)))` | ✅ durum ayrımı | yok |
| 3 | `x * (y + (y * z)) = y * (x + (x * z))` | ✅ ring | yok |
| 4 | `max(x, min(y, (x * x))) = min((x * x), max(x, y))` | ✅ min/max açılımı | yok |
| 5 | `min(x, (x * y)) = min(x, (y * max(x, z)))` | ✅ durum ayrımı | yok |
| 6 | `x + max(y, z) = max(y, (x + max(y, z)))` | ✅ omega | yok |
| 7 | `x + max(y, z) = max((x + y), (x + z))` | ✅ omega | taranmadı |
| 8 | `min(x, max(y, z)) = min(x, max(y, min(x, z)))` | ✅ omega | taranmadı |
| 9 | `min(x, max(y, z)) = max(min(x, y), min(x, z))` | ✅ omega | taranmadı |
| 10 | `max(x, min(y, z)) = max(x, min(y, max(x, z)))` | ✅ omega | taranmadı |
| 11 | `max(x, min(y, z)) = min(max(x, y), max(x, z))` | ✅ omega | taranmadı |
| 12 | `x * (x + y) = max(x, (x * (x + y)))` | ✅ durum ayrımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
