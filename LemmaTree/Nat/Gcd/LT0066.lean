/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0066 · Ardışık sayıların aralarında asallığıyla çarpanı atma

`Nat.gcd x (y + 1) = Nat.gcd (x * y) (y + 1)`

Keşif oturumu 2026-12-09-gcd1, aday 9; kanıt elle. y ile y+1 aralarında asal olduğundan y çarpanı EBOB'u değiştirmez.

---
id: LT-0066
name: LemmaTree.Nat.gcd_add_one_eq_gcd_mul_add_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, mul, aralarında-asal]
---
-/

namespace LemmaTree.Nat

/-- Ardışık sayıların aralarında asallığıyla çarpanı atma: `Nat.gcd x (y + 1) = Nat.gcd (x * y) (y + 1)` -/
theorem gcd_add_one_eq_gcd_mul_add_one (x y : Nat) :
    Nat.gcd x (y + 1) = Nat.gcd (x * y) (y + 1) := by
  have hc : Nat.Coprime y (y + 1) := by simp
  rw [Nat.mul_comm, Nat.Coprime.gcd_mul_left_cancel x hc]

end LemmaTree.Nat
