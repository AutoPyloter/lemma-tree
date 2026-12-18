# Günlük keşif · 2026-12-18-5

İşlemler: `max phi minfac pi` · sabitler: `[0]` · boyut ≤ 7 · 49764 terim → 6376565 ham eşit çift → **221 yasa** → 10 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 0**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `max(x, π(max(y, minFac(x)))) = max(x, π(max(y, minFac(0))))` | ❌ | taranmadı |
| 2 | `φ(φ(π(max(x, minFac(0))))) = φ(max(minFac(0), φ(π(x))))` | ❌ | taranmadı |
| 3 | `max(x, minFac(π(y))) = max(x, minFac(π(max(x, y))))` | ❌ | taranmadı |
| 4 | `max(x, π(minFac(y))) = max(x, π(minFac(max(x, y))))` | ❌ | taranmadı |
| 5 | `max(x, π(minFac(y))) = max(x, π(max(x, minFac(y))))` | ❌ | taranmadı |
| 6 | `max(x, minFac(y)) = max(x, minFac(max(y, π(x))))` | ❌ | taranmadı |
| 7 | `π(π(φ(x))) = π(π(max(φ(x), minFac(0))))` | ❌ | taranmadı |
| 8 | `π(π(π(x))) = π(π(max(minFac(0), π(x))))` | ❌ | taranmadı |
| 9 | `π(x) = π(max(x, φ(minFac(π(x)))))` | ❌ | taranmadı |
| 10 | `π(x) = π(max(x, π(minFac(π(x)))))` | ❌ | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-18-5 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
