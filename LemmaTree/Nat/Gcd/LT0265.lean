/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0262

/-!
# LT-0265 · ebob(x, min(x,y)) · ebob(y, min(x,y)) · ekok(x,y) = x · y · min(x,y)

`Nat.gcd x (min x y) * Nat.gcd y (min x y) * Nat.lcm x y = x * y * min x y`

LT-0262 (ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y)) ile Mathlib'deki `Nat.gcd_mul_lcm` birleştirilerek türetildi: ebob(x,y) çarpanı ekok ile birleşip x · y olur.

---
id: LT-0265
name: LemmaTree.Nat.gcd_min_mul_gcd_min_mul_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-24
method: elle-turetim
mathlib: none
tags: [gcd, lcm, min, mul, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, min(x,y)) · ebob(y, min(x,y)) · ekok(x,y) = x · y · min(x,y): `Nat.gcd x (min x y) * Nat.gcd y (min x y) * Nat.lcm x y = x * y * min x y` -/
theorem gcd_min_mul_gcd_min_mul_lcm (x y : Nat) :
    Nat.gcd x (min x y) * Nat.gcd y (min x y) * Nat.lcm x y = x * y * min x y := by
  rw [gcd_min_mul_gcd_min_eq_gcd_mul_min, Nat.mul_right_comm (Nat.gcd x y), Nat.gcd_mul_lcm]

end LemmaTree.Nat
