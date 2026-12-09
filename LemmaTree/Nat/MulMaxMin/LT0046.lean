/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0046 · Kırpmada toplam yerine maksimum

`min x (x * (y + z)) = min x (x * max y z)`

Günlük keşif 2026-12-09-gece5, aday 1. Mathlib taraması: yok.

---
id: LT-0046
name: LemmaTree.Nat.min_mul_add_eq_min_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Kırpmada toplam yerine maksimum: `min x (x * (y + z)) = min x (x * max y z)` -/
theorem min_mul_add_eq_min_mul_max (x y z : Nat) :
    min x (x * (y + z)) = min x (x * max y z) := by
  (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> rcases Nat.eq_zero_or_pos z with rfl | hz <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> (first | omega | nlinarith [Nat.mul_le_mul_left x (Nat.zero_le x), Nat.mul_le_mul_left x (Nat.zero_le y), Nat.mul_le_mul_left x (Nat.zero_le z), Nat.mul_le_mul_left y (Nat.zero_le x), Nat.mul_le_mul_left y (Nat.zero_le y), Nat.mul_le_mul_left y (Nat.zero_le z), Nat.mul_le_mul_left z (Nat.zero_le x), Nat.mul_le_mul_left z (Nat.zero_le y), Nat.mul_le_mul_left z (Nat.zero_le z)]))

end LemmaTree.Nat
