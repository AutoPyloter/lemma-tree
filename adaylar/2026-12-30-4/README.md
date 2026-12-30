# Günlük keşif · 2026-12-30-4

İşlemler: `max * minfac` · sabitler: `[0]` · boyut ≤ 7 · 22140 terim → 8402823 ham eşit çift → **28 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac(x) = minFac((x * (x * minFac(x))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-30-4 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
