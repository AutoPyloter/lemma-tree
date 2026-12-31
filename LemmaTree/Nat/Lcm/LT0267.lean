/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0195

/-!
# LT-0267 · ebob(x, y − x) · ekok(x, max(x,y)) = x · max(x,y)

`Nat.gcd x (y - x) * Nat.lcm x (max x y) = x * max x y`

LT-0195 (ebob(x, max(x,y)) = ebob(x, y − x)) ile Mathlib'deki `Nat.gcd_mul_lcm` birleştirilerek türetildi: ters yöndeki kesik farkla alınan ebob, max ile alınan ekokun tümleyenidir.

---
id: LT-0267
name: LemmaTree.Nat.gcd_tsub_mul_lcm_max_eq_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-31
method: elle-turetim
mathlib: none
tags: [gcd, lcm, tsub, max, mul, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, y − x) · ekok(x, max(x,y)) = x · max(x,y): `Nat.gcd x (y - x) * Nat.lcm x (max x y) = x * max x y` -/
theorem gcd_tsub_mul_lcm_max_eq_mul_max (x y : Nat) :
    Nat.gcd x (y - x) * Nat.lcm x (max x y) = x * max x y := by
  rw [← gcd_max_eq_gcd_tsub, Nat.gcd_mul_lcm]

end LemmaTree.Nat
