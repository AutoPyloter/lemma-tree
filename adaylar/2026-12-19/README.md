# Günlük keşif · 2026-12-19

İşlemler: `- min phi pi` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 394372984 ham eşit çift → **165 yasa** → 6 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `φ(x) - (x - π(x)) = π(x) - (x - φ(x))` | ❌ | taranmadı |
| 2 | `π(x) - π(y) = π(x) - π(min(x, y))` | ❌ | taranmadı |
| 3 | `φ(π(x)) - y = φ(π(x)) - min(x, y)` | ❌ | taranmadı |
| 4 | `π(φ(x)) - y = π(φ(x)) - min(x, y)` | ❌ | taranmadı |
| 5 | `π(π(x)) - y = π(π(x)) - min(x, y)` | ❌ | taranmadı |
| 6 | `π(x) - y = π(x) - min(x, y)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-19 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
