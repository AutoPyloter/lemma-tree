/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0037 · İki ile kırpılmış çarpım

`x * max y (1 + 1) = max (x + x) (x * y)`

Günlük keşif 2026-12-09-gece1, aday 6. Mathlib taraması: yok.

---
id: LT-0037
name: LemmaTree.Nat.mul_max_two_eq_max_add_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max]
---
-/

namespace LemmaTree.Nat

/-- İki ile kırpılmış çarpım: `x * max y (1 + 1) = max (x + x) (x * y)` -/
theorem mul_max_two_eq_max_add_mul (x y : Nat) :
    x * max y (1 + 1) = max (x + x) (x * y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
