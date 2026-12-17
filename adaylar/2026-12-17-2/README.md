# Günlük keşif · 2026-12-17-2

İşlemler: `max min phi pi` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 120118934 ham eşit çift → **149 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, max(y, φ(π(x)))) = max(φ(π(x)), min(x, y))` | ❌ | taranmadı |
| 2 | `min(x, max(y, π(φ(x)))) = max(π(φ(x)), min(x, y))` | ❌ | taranmadı |
| 3 | `min(x, max(y, π(π(x)))) = max(π(π(x)), min(x, y))` | ❌ | taranmadı |
| 4 | `min(x, max(y, π(x))) = max(π(x), min(x, y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
