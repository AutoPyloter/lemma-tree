# Günlük keşif · 2026-12-09-gece13

İşlemler: `+ - max min` · sabitler: `[0, 1]` · boyut ≤ 7 · 204105 terim → 1024944732 ham eşit çift → **158 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 8**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, (y + (x - z))) = x + (y - min(x, z))` | ✅ omega | yok |
| 2 | `x + (y - (x - z)) = max(x, (y + min(x, z)))` | ✅ omega | yok |
| 3 | `min(1, (x + (y + z))) = min(1, max(x, (y + z)))` | ✅ omega | yok |
| 4 | `min(1, (x + (y + z))) = min(1, (x + max(y, z)))` | ✅ omega | yok |
| 5 | `min(1, (x + (y + z))) = min(1, max(x, max(y, z)))` | ✅ omega | yok |
| 6 | `1 - min(x, (y + z)) = 1 - min(x, max(y, z))` | ✅ omega | yok |
| 7 | `min(1, (x + (y - z))) = min(1, max(x, (y - z)))` | ✅ omega | yok |
| 8 | `min(1, (x + min(y, z))) = min(1, max(x, min(y, z)))` | ✅ omega | yok |
| 9 | `x + (x - min(y, 1)) = (x + x) - min(y, 1)` | ✅ omega | taranmadı |
| 10 | `x + max(x, min(y, 1)) = max((x + x), min(y, 1))` | ✅ omega | taranmadı |
| 11 | `x + max(x, (1 - y)) = max((x + x), (1 - y))` | ✅ omega | taranmadı |
| 12 | `min(x, (y - (x - 1))) = min(x, ((y + 1) - x))` | ✅ omega | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gece13 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
