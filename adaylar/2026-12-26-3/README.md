# Günlük keşif · 2026-12-26-3

İşlemler: `- % minfac` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 117371925 ham eşit çift → **319 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `minFac((minFac(x) - 1)) = minFac((1 - (x % minFac(0))))` | ❌ | taranmadı |
| 2 | `minFac((x - 1)) = minFac((minFac((x - 1)) % x))` | ❌ | taranmadı |
| 3 | `minFac(x) = minFac((minFac(x) % (1 - x)))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-26-3 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
