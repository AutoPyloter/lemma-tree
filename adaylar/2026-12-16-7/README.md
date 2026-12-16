# Günlük keşif · 2026-12-16-7

İşlemler: `max min %` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 393570784 ham eşit çift → **125 yasa** → 5 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 2**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, max(y, (x % z))) = max(min(x, y), (x % z))` | ❌ | taranmadı |
| 2 | `(x % y) % x = x % min(x, max(y, 1))` | ❌ | taranmadı |
| 3 | `(x % y) % x = x % max(1, min(x, y))` | ❌ | taranmadı |
| 4 | `x % max(x, y) = min(x, y) % y` | ✅ EBOB şablonu | yok |
| 5 | `x % min(x, y) = max(x, y) % y` | ✅ EBOB şablonu | yok |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-16-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
