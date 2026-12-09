/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0085 · Kesik farkla çarpımı kırpma

`min x (x * (y - z)) = x * min 1 (y - z)`

Günlük keşif 2026-12-09-gece14, aday 1. Mathlib taraması: yok.

---
id: LT-0085
name: LemmaTree.Nat.min_mul_sub_eq_mul_min_one_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Kesik farkla çarpımı kırpma: `min x (x * (y - z)) = x * min 1 (y - z)` -/
theorem min_mul_sub_eq_mul_min_one_sub (x y z : Nat) :
    min x (x * (y - z)) = x * min 1 (y - z) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
