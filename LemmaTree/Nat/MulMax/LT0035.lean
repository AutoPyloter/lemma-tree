/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0035 · Maksimumla çarpımın maksimumu

`max x (y * max x y) = max x y * max y 1`

Günlük keşif 2026-12-09-gece1, aday 3. Mathlib taraması: yok.

---
id: LT-0035
name: LemmaTree.Nat.max_mul_max_eq_max_mul_max_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max]
---
-/

namespace LemmaTree.Nat

/-- Maksimumla çarpımın maksimumu: `max x (y * max x y) = max x y * max y 1` -/
theorem max_mul_max_eq_max_mul_max_one (x y : Nat) :
    max x (y * max x y) = max x y * max y 1 := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
