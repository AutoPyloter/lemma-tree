# Günlük keşif · 2026-12-12-2

İşlemler: `- minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 16492 terim → 6627946 ham eşit çift → **101 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `π(x) = π(x) - (minFac(x) - x)` | ❌ | taranmadı |
| 2 | `π(x) = π(x) - (minFac(0) - x)` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-12-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
