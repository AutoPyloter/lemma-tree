/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0068 · İç EBOB'u çarpana gömme

`Nat.gcd x (y * z) = Nat.gcd x (y * Nat.gcd x z)`

Keşif oturumu 2026-12-09-gcd1, aday 7; kanıt elle: y·gcd(x,z) = gcd(yx, yz) ve gcd(x, yx) = x.

---
id: LT-0068
name: LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, mul]
---
-/

namespace LemmaTree.Nat

/-- İç EBOB'u çarpana gömme: `Nat.gcd x (y * z) = Nat.gcd x (y * Nat.gcd x z)` -/
theorem gcd_mul_eq_gcd_mul_gcd (x y z : Nat) :
    Nat.gcd x (y * z) = Nat.gcd x (y * Nat.gcd x z) := by
  rw [← Nat.gcd_mul_left y x z, ← Nat.gcd_assoc]
  simp

end LemmaTree.Nat
