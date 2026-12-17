# Günlük keşif · 2026-12-17-11

İşlemler: `+ max pi` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 8637243 ham eşit çift → **40 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(1, π(π(x))) = π(max(π(x), (1 + 1)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-17-11 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
