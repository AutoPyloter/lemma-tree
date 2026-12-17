# Günlük keşif · 2026-12-17

İşlemler: `min * lcm pi` · sabitler: `[0]` · boyut ≤ 7 · 60460 terim → 736084572 ham eşit çift → **54 yasa** → 4 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `min(x, π((x * π(x)))) = min(x, (π(x) * π(x)))` | ❌ | taranmadı |
| 2 | `min(x, π((x * x))) = min(x, (x * π(x)))` | ❌ | taranmadı |
| 3 | `π(x) = π(min(x, π((x * x))))` | ❌ | taranmadı |
| 4 | `π(x) = π(min(x, (x * π(x))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
