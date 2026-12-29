# Günlük keşif · 2026-12-29-9

İşlemler: `- lcm minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 166135045 ham eşit çift → **164 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `π((minFac(lcm(x, y)) - x)) = π(minFac(lcm(x, y))) - x` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-29-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
