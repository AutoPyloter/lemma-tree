/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0080 · Maksimum çarpımı böler: max = gcd(max, x·y)

`max x y = Nat.gcd (max x y) (x * y)`

Keşif oturumu 2026-12-09-gece12, aday 9; kanıt elle. LT-0065'in (minimum çarpımı böler) max karşılığı.

---
id: LT-0080
name: LemmaTree.Nat.max_eq_gcd_max_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, max, mul]
---
-/

namespace LemmaTree.Nat

/-- Maksimum çarpımı böler: max = gcd(max, x·y): `max x y = Nat.gcd (max x y) (x * y)` -/
theorem max_eq_gcd_max_mul (x y : Nat) :
    max x y = Nat.gcd (max x y) (x * y) := by
  symm; apply Nat.gcd_eq_left
  rcases Nat.le_total x y with h | h
  · rw [Nat.max_eq_right h]; exact Nat.dvd_mul_left y x
  · rw [Nat.max_eq_left h]; exact Nat.dvd_mul_right x y

end LemmaTree.Nat
