/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0065 · Minimum çarpımı böler: min = gcd(x·y, min)

`min x y = Nat.gcd (x * y) (min x y)`

Keşif motoru (`* gcd min`) çıktısında; kanıt elle.

---
id: LT-0065
name: LemmaTree.Nat.min_eq_gcd_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, min, mul]
---
-/

namespace LemmaTree.Nat

/-- Minimum çarpımı böler: min = gcd(x·y, min): `min x y = Nat.gcd (x * y) (min x y)` -/
theorem min_eq_gcd_mul_min (x y : Nat) :
    min x y = Nat.gcd (x * y) (min x y) := by
  symm; apply Nat.gcd_eq_right
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h]; exact Nat.dvd_mul_right x y
  · rw [Nat.min_eq_right h]; exact Nat.dvd_mul_left y x

end LemmaTree.Nat
