# Günlük keşif · 2026-12-09-gcd1

İşlemler: `+ * gcd` · sabitler: `[0, 1]` · boyut ≤ 7 · 86705 terim → 162465353 ham eşit çift → **37 yasa** → 12 yeni aday

🌱 **Terfiye hazır (Lean kanıtladı, Mathlib'de bulunamadı): 1**

| No | Özdeşlik | Lean | Mathlib |
|---|---|---|---|
| 1 | `x * gcd(y, (1 + 1)) = gcd((x + x), (x * y))` | ❌ | taranmadı |
| 2 | `gcd((x + x), (y + y)) = gcd(x, y) + gcd(x, y)` | ❌ | taranmadı |
| 3 | `x * gcd(y, z) = gcd((x * y), (x * z))` | ✅ gcd simp | var: exact Eq.symm (Nat.gcd_mul_left x y z) |
| 4 | `gcd(x, (1 + 1)) = gcd((x * x), (1 + 1))` | ❌ | taranmadı |
| 5 | `x + (y + z) = y + (x + z)` | ✅ omega | var: exact Nat.add_left_comm x y z |
| 6 | `x * (y * z) = y * (x * z)` | ✅ ring | var: exact Nat.mul_left_comm x y z |
| 7 | `gcd(x, gcd(y, z)) = gcd(y, gcd(x, z))` | ✅ grind | var: exact Nat.gcd_left_comm x y z |
| 8 | `gcd(x, y) = gcd(x, (y + (x * z)))` | ✅ gcd simp | var: exact Eq.symm (Nat.gcd_add_mul_left_right x y z) |
| 9 | `x + (x * y) = x * (y + 1)` | ✅ ring | yok |
| 10 | `1 + 1 = gcd((x + x), (1 + 1))` | ❌ | taranmadı |
| 11 | `x = gcd(x, (y * (x * z)))` | ❌ | taranmadı |
| 12 | `gcd(x, y) = gcd(x, (x + y))` | ✅ gcd simp | taranmadı |

Bir adayı kütüphaneye almak için:

```bash
python scripts/lt.py terfi 2026-12-09-gcd1 <no> --alan Nat/... --ad <lean_adi> --baslik "..." --yazar "Ad Soyad" --github kullanici
```
