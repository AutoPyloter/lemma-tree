/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0076 · Çarpım ve EBOB ile maksimum

`max x (max y (x * y)) = max (x * y) (Nat.gcd x y)`

Günlük keşif 2026-12-09-gece12, aday 1. Mathlib taraması: yok.

---
id: LT-0076
name: LemmaTree.Nat.max_max_mul_eq_max_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, max, mul]
---
-/

namespace LemmaTree.Nat

/-- Çarpım ve EBOB ile maksimum: `max x (max y (x * y)) = max (x * y) (Nat.gcd x y)` -/
theorem max_max_mul_eq_max_mul_gcd (x y : Nat) :
    max x (max y (x * y)) = max (x * y) (Nat.gcd x y) := by
  (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> (first | omega | nlinarith [Nat.mul_le_mul_left x (Nat.zero_le x), Nat.mul_le_mul_left x (Nat.zero_le y), Nat.mul_le_mul_left y (Nat.zero_le x), Nat.mul_le_mul_left y (Nat.zero_le y)]))

end LemmaTree.Nat
