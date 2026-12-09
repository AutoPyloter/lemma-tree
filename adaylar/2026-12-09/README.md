# Günlük keşif · 2026-12-09

İşlemler: `- min *` · sabitler: `[0]` · boyut ≤ 7 · 35764 terim → 222731118 ham eşit çift → **71 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 5**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - (x * min(y, z)) = x - (x * (y * z))` | ✅ omega | taranmadı |
| 2 | `min(x, (x * min(y, z))) = min(x, (x * (y * z)))` | ✅ durum ayrımı | yok |
| 3 | `x - min(y, (x * z)) = x - min(y, (y * z))` | ✅ omega | taranmadı |
| 4 | `min(x, min(y, (x * z))) = min(x, min(y, (y * z)))` | ✅ durum ayrımı | yok |
| 5 | `min(x, (y - (y * z))) = min(y, (x - (x * z)))` | ✅ omega | taranmadı |
| 6 | `min(x, (y - (y * z))) = min(x, y) - (x * z)` | ✅ omega | taranmadı |
| 7 | `x * (y - (y * z)) = y * (x - (x * z))` | ✅ omega | taranmadı |
| 8 | `x * min(y, (y * z)) = y * min(x, (x * z))` | ✅ min/max açılımı | yok |
| 9 | `x * ((y * z) - y) = y * ((x * z) - x)` | ✅ omega | taranmadı |
| 10 | `min((x - y), (x - z)) = (x - y) - (z - y)` | ✅ omega | yok |
| 11 | `min((x - y), (x * z)) = min(x, (x * z)) - y` | ✅ durum ayrımı | yok |
| 12 | `x - (x * (y - x)) = x - (y * (y - x))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
