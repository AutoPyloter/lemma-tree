# Günlük keşif · 2026-12-24-7

İşlemler: `- max min *` · sabitler: `[0]` · boyut ≤ 7 · 84036 terim → 606214206 ham eşit çift → **67 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * (y - x) = min(x, y) * (y - x)` | ✅ grind | yok |
| 2 | `x - (y * y) = max(x, y) - (y * y)` | ❌ | taranmadı |
| 3 | `x - y = x - min(y, (x * x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-24-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
