/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0067 · EBOB'da çarpanın içine öteleme

`Nat.gcd x (y * z) = Nat.gcd x (y * (x + z))`

Keşif oturumu 2026-12-09-gcd1, aday 6; kanıt elle.

---
id: LT-0067
name: LemmaTree.Nat.gcd_mul_eq_gcd_mul_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, mul, öteleme]
---
-/

namespace LemmaTree.Nat

/-- EBOB'da çarpanın içine öteleme: `Nat.gcd x (y * z) = Nat.gcd x (y * (x + z))` -/
theorem gcd_mul_eq_gcd_mul_add (x y z : Nat) :
    Nat.gcd x (y * z) = Nat.gcd x (y * (x + z)) := by
  rw [Nat.mul_add, Nat.mul_comm y x, Nat.gcd_mul_left_add_right]

end LemmaTree.Nat
