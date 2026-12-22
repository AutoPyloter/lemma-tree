# Günlük keşif · 2026-12-22-2

İşlemler: `- max lcm` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 330000349 ham eşit çift → **86 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `lcm(x, (x - y)) = lcm((x - y), max(x, y))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-22-2 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
