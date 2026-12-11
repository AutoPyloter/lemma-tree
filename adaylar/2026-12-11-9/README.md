# Günlük keşif · 2026-12-11-9

İşlemler: `* minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 16492 terim → 14295519 ham eşit çift → **15 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((x * π(y))) = minFac((x * (x * π(y))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-11-9 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
