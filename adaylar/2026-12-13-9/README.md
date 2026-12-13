# Günlük keşif · 2026-12-13-9

İşlemler: `- lcm pi` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 61340091 ham eşit çift → **40 yasa** → 2 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x - lcm(x, (y - x)) = x - lcm(y, (y - x))` | ❌ | taranmadı |
| 2 | `lcm(x, y) - x = lcm(x, (lcm(x, y) - x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-13-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
