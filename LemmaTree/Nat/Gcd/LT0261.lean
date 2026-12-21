/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0168
import LemmaTree.Nat.Gcd.LT0195
import LemmaTree.Nat.Gcd.LT0224

/-!
# LT-0261 · ebob(x, min(x,y)) · ebob(x, max(x,y)) = x · ebob(x,y)

`Nat.gcd x (min x y) * Nat.gcd x (max x y) = x * Nat.gcd x y`

LT-0224 (ebob(x, x - y) · ebob(x, y - x) = x · ebob(x,y)) içindeki iki kesik çıkarma, LT-0168 (ebob(x, x - y) = ebob(x, min(x,y))) ve LT-0195 (ebob(x, max(x,y)) = ebob(x, y - x)) ile min/max'a çevrilerek türetildi.

---
id: LT-0261
name: LemmaTree.Nat.gcd_min_mul_gcd_max_eq_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-21
method: elle-turetim
mathlib: none
tags: [gcd, min, max, mul, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, min(x,y)) · ebob(x, max(x,y)) = x · ebob(x,y): `Nat.gcd x (min x y) * Nat.gcd x (max x y) = x * Nat.gcd x y` -/
theorem gcd_min_mul_gcd_max_eq_mul_gcd (x y : Nat) :
    Nat.gcd x (min x y) * Nat.gcd x (max x y) = x * Nat.gcd x y := by
  rw [← gcd_tsub_eq_gcd_min, gcd_max_eq_gcd_tsub, gcd_tsub_mul_gcd_tsub_eq_mul_gcd]

end LemmaTree.Nat
