/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0168

/-!
# LT-0266 · ebob(x, x − y) · ekok(x, min(x,y)) = x · min(x,y)

`Nat.gcd x (x - y) * Nat.lcm x (min x y) = x * min x y`

LT-0168 (ebob(x, x − y) = ebob(x, min(x,y))) ile Mathlib'deki `Nat.gcd_mul_lcm` birleştirilerek türetildi: kesik farkla alınan ebob, min ile alınan ekokun tam tümleyenidir.

---
id: LT-0266
name: LemmaTree.Nat.gcd_tsub_mul_lcm_min_eq_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-31
method: elle-turetim
mathlib: none
tags: [gcd, lcm, tsub, min, mul, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, x − y) · ekok(x, min(x,y)) = x · min(x,y): `Nat.gcd x (x - y) * Nat.lcm x (min x y) = x * min x y` -/
theorem gcd_tsub_mul_lcm_min_eq_mul_min (x y : Nat) :
    Nat.gcd x (x - y) * Nat.lcm x (min x y) = x * min x y := by
  rw [gcd_tsub_eq_gcd_min, Nat.gcd_mul_lcm]

end LemmaTree.Nat
