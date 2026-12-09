/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0132 · Kalan ile max'ın toplamı

`max 1 (x + x % y) = x % y + max x 1`

Günlük keşif 2026-12-09-genis-mod, aday 12. Mathlib taraması: bulunamadı.

---
id: LT-0132
name: LemmaTree.Nat.max_one_add_mod_eq_mod_add_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mod, max]
---
-/

namespace LemmaTree.Nat

/-- Kalan ile max'ın toplamı: `max 1 (x + x % y) = x % y + max x 1` -/
theorem max_one_add_mod_eq_mod_add_max (x y : Nat) :
    max 1 (x + x % y) = x % y + max x 1 := by
  (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> (first | omega | nlinarith [Nat.mul_le_mul_left x (Nat.zero_le x), Nat.mul_le_mul_left x (Nat.zero_le y), Nat.mul_le_mul_left y (Nat.zero_le x), Nat.mul_le_mul_left y (Nat.zero_le y)]))

end LemmaTree.Nat
