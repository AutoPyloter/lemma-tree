# Günlük keşif · 2026-12-14

İşlemler: `+ * phi` · sabitler: `[0, 1]` · boyut ≤ 7 · 47785 terim → 50828762 ham eşit çift → **19 yasa** → 3 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `φ(x) * (y + y) = y * (φ(x) + φ(x))` | ✅ ring | yok |
| 2 | `φ((x + (x * x))) = φ(x) * φ((x + 1))` | ❌ | taranmadı |
| 3 | `φ((x * (x + x))) = x * φ((x + x))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-14 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
