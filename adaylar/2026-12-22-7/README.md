# Günlük keşif · 2026-12-22-7

İşlemler: `+ min phi minfac` · sabitler: `[0]` · boyut ≤ 7 · 58332 terim → 47613317 ham eşit çift → **103 yasa** → 1 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `φ(φ(minFac(x))) = φ(φ((minFac(x) + minFac(x))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-22-7 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
