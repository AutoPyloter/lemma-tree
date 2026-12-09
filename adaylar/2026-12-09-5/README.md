# Günlük keşif · 2026-12-09-5

İşlemler: `min *` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 16627092385 ham eşit çift → **26 yasa** → 14 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 10**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * min(x, min(y, (x * z))) = min(x, y) * min(x, (x * z))` | ✅ durum ayrımı | yok |
| 2 | `min(x, (y * min(y, (x * z)))) = min(x, (y * min(y, (y * z))))` | ✅ durum ayrımı | yok |
| 3 | `min(x, (y * min(y, (x * z)))) = min(x, min((x * z), (y * y)))` | ✅ durum ayrımı | yok |
| 4 | `min((x * x), (y * min(x, z))) = min((y * z), (x * min(x, y)))` | ✅ min/max açılımı | yok |
| 5 | `min((x * y), (z * min(x, y))) = min((x * z), (y * min(x, z)))` | ✅ min/max açılımı | yok |
| 6 | `x * min(y, (y * z)) = x * min(y, (x * (y * z)))` | ✅ durum ayrımı | yok |
| 7 | `min((x * x), (y * y)) = min((x * x), (y * min(x, y)))` | ✅ min/max açılımı | yok |
| 8 | `x * min(y, z) = x * min(y, min(z, (x * y)))` | ✅ durum ayrımı | yok |
| 9 | `x * min(y, z) = min(y, z) * min(x, (x * y))` | ✅ durum ayrımı | yok |
| 10 | `min(x, (y * z)) = min(x, (y * min(z, (x * x))))` | ✅ durum ayrımı | yok |
| 11 | `min(x, (y * z)) = min(x, (y * min(z, (x * y))))` | ✅ durum ayrımı | taranmadı |
| 12 | `min(x, (y * z)) = min(x, (y * min(z, (x * z))))` | ✅ durum ayrımı | taranmadı |
| 13 | `min(x, y) = min(x, min(y, (x * y)))` | ✅ durum ayrımı | taranmadı |
| 14 | `x * y = x * min(y, (x * y))` | ✅ durum ayrımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
