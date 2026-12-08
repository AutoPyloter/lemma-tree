/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import LemmaTree.Nat.TSubMaxMin.LT0019
import LemmaTree.Nat.MulMin.LT0040

/-!
# LT-0045 · Karelerin maksimumu = maksimumun karesi

`max (x * x) (y * y) = max x y * max x y`

LT-0040'ın (karelerin minimumu) max karşılığı; LT-0019 ile max = toplam − min biçimine geçilerek türetilir. İki ailenin (TSubMaxMin ve MulMin) birleştiği ilk dal.

---
id: LT-0045
name: LemmaTree.Nat.max_mul_self_eq_max_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mul, max, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Karelerin maksimumu = maksimumun karesi: `max (x * x) (y * y) = max x y * max x y` -/
theorem max_mul_self_eq_max_mul_max (x y : Nat) :
    max (x * x) (y * y) = max x y * max x y := by
  rw [max_eq_add_sub_min (x * x) (y * y), min_mul_self_eq_min_mul_min, max_eq_add_sub_min x y]
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h]; simp
  · rw [Nat.min_eq_right h]; simp

end LemmaTree.Nat
