# Günlük keşif · 2026-12-11-6

İşlemler: `- max pi` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 15491619 ham eşit çift → **58 yasa** → 8 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `π(x) - π(y) = π(max(x, y)) - π(y)` | ❌ | taranmadı |
| 2 | `π(π(x)) - y = π(π(max(x, y))) - y` | ❌ | taranmadı |
| 3 | `π(π(x)) - y = π(max(y, π(x))) - y` | ❌ | taranmadı |
| 4 | `π(x) - y = π(max(x, π(y))) - y` | ❌ | taranmadı |
| 5 | `x - y = max(x, π(π(y))) - y` | ❌ | taranmadı |
| 6 | `π(π(x)) = x - (x - π(π(x)))` | ❌ | taranmadı |
| 7 | `x - y = max(x, π(y)) - y` | ❌ | taranmadı |
| 8 | `π(x) = x - (x - π(x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-11-6 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
