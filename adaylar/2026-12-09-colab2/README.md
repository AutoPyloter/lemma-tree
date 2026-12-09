# Günlük keşif · 2026-12-09-colab2

İşlemler: `max *` · sabitler: `[0]` · boyut ≤ 9 · 240164 terim → 2054712769 ham eşit çift → **25 yasa** → 16 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * max(y, (x * (y * z))) = y * max(x, (x * (x * z)))` | ✅ min/max açılımı | yok |
| 2 | `x * max(y, (y * (z * z))) = y * max(x, (x * (z * z)))` | ✅ min/max açılımı | yok |
| 3 | `x * max(y, (z * max(y, z))) = max(y, z) * max(x, (x * z))` | ❌ | taranmadı |
| 4 | `max((x * x), (y * max(x, z))) = max((y * z), (x * max(x, y)))` | ✅ min/max açılımı | yok |
| 5 | `max((x * y), (z * max(x, y))) = max((x * z), (y * max(x, z)))` | ✅ min/max açılımı | yok |
| 6 | `x * (x * max(y, z)) = x * max(y, (x * max(y, z)))` | ❌ | taranmadı |
| 7 | `x * (y * max(x, z)) = x * max(y, (y * max(x, z)))` | ❌ | taranmadı |
| 8 | `x * max(y, (x * z)) = x * max(y, max(z, (x * z)))` | ✅ durum ayrımı | yok |
| 9 | `max(x, y) * max(x, z) = max(x, (max(x, y) * max(x, z)))` | ❌ | taranmadı |
| 10 | `x * (x * max(x, y)) = max(x, (x * (x * max(x, y))))` | ❌ | taranmadı |
| 11 | `x * (x * (x * y)) = x * max(y, (x * (x * y)))` | ❌ | taranmadı |
| 12 | `x * (x * (y * y)) = x * max(y, (x * (y * y)))` | ❌ | taranmadı |
| 13 | `x * max(y, (x * x)) = max(x, (x * max(y, (x * x))))` | ❌ | taranmadı |
| 14 | `max((x * x), (y * y)) = max((x * x), (y * max(x, y)))` | ✅ min/max açılımı | yok |
| 15 | `x * (x * (x * x)) = max(x, (x * (x * (x * x))))` | ✅ durum ayrımı | yok |
| 16 | `x * x = max(x, (x * x))` | ✅ min/max açılımı | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-colab2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
