# Günlük keşif · 2026-12-09-gece14

İşlemler: `- max min *` · sabitler: `[0, 1]` · boyut ≤ 7 · 204105 terim → 2596566901 ham eşit çift → **213 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 4**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, (x * (y - z))) = x * min(1, (y - z))` | ✅ min/max açılımı | yok |
| 2 | `min(x, (x * max(y, z))) = x * min(1, max(y, z))` | ✅ min/max açılımı | yok |
| 3 | `min(x, (x * min(y, z))) = x * min(y, min(z, 1))` | ✅ min/max açılımı | yok |
| 4 | `x - max(y, (x * z)) = (x - y) * (1 - z)` | ✅ min/max açılımı | taranmadı |
| 5 | `min(x, (y - (y * z))) = min(x, y) * (1 - z)` | ✅ min/max açılımı | taranmadı |
| 6 | `1 - min(x, (y - z)) = 1 - (x * (y - z))` | ✅ min/max açılımı | taranmadı |
| 7 | `1 - min(x, max(y, z)) = 1 - (x * max(y, z))` | ✅ min/max açılımı | taranmadı |
| 8 | `min(1, max(x, min(y, z))) = min(1, max(x, (y * z)))` | ✅ min/max açılımı | yok |
| 9 | `1 - min(x, min(y, z)) = 1 - (x * min(y, z))` | ✅ min/max açılımı | taranmadı |
| 10 | `1 - min(x, min(y, z)) = 1 - min(x, (y * z))` | ✅ min/max açılımı | taranmadı |
| 11 | `1 - min(x, min(y, z)) = 1 - (x * (y * z))` | ✅ min/max açılımı | taranmadı |
| 12 | `min((x - y), (x * z)) = (x - y) * min(z, 1)` | ✅ min/max açılımı | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece14 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
