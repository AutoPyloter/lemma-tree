/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0078 · Kare ile bir'in maksimumu

`max 1 (x * x) = max x 1 * max x 1`

Günlük keşif 2026-12-09-gece12, aday 6. Mathlib taraması: yok.

---
id: LT-0078
name: LemmaTree.Nat.max_one_mul_self_eq_max_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max, kare]
---
-/

namespace LemmaTree.Nat

/-- Kare ile bir'in maksimumu: `max 1 (x * x) = max x 1 * max x 1` -/
theorem max_one_mul_self_eq_max_mul_max (x : Nat) :
    max 1 (x * x) = max x 1 * max x 1 := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
