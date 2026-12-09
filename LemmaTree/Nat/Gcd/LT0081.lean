/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0065
import LemmaTree.Nat.Gcd.LT0080

/-!
# LT-0081 · İki EBOB'un çarpımı = x·y

`Nat.gcd (max x y) (x * y) * Nat.gcd (x * y) (min x y) = x * y`

LT-0065 (min çarpımı böler) ile LT-0080 (max çarpımı böler) birleşir: iki EBOB tam olarak max·min = x·y verir.

---
id: LT-0081
name: LemmaTree.Nat.gcd_max_mul_mul_gcd_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [gcd, max, min, mul, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- İki EBOB'un çarpımı = x·y: `Nat.gcd (max x y) (x * y) * Nat.gcd (x * y) (min x y) = x * y` -/
theorem gcd_max_mul_mul_gcd_mul_min (x y : Nat) :
    Nat.gcd (max x y) (x * y) * Nat.gcd (x * y) (min x y) = x * y := by
  rw [← max_eq_gcd_max_mul, ← min_eq_gcd_mul_min]
  rcases Nat.le_total x y with h | h
  · rw [Nat.max_eq_right h, Nat.min_eq_left h, Nat.mul_comm]
  · rw [Nat.max_eq_left h, Nat.min_eq_right h]

end LemmaTree.Nat
