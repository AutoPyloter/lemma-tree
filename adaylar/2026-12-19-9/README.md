# Günlük keşif · 2026-12-19-9

İşlemler: `- gcd pi` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 11612475 ham eşit çift → **47 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `gcd(x, π(π(x))) = gcd(x, (x - π(π(x))))` | ❌ | taranmadı |
| 2 | `gcd(x, π(x)) = gcd(π(x), (x - π(x)))` | ❌ | taranmadı |
| 3 | `gcd(x, π(x)) = gcd(x, (x - π(x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-19-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
