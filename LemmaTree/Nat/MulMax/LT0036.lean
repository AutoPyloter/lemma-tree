/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0036 · Toplananı maksimumdan dışarı alma (çarpımlı)

`max x (y + (x * y)) = y + max x (x * y)`

Günlük keşif 2026-12-09-gece1, aday 4. Mathlib taraması: yok.

---
id: LT-0036
name: LemmaTree.Nat.max_add_mul_eq_add_max_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max]
---
-/

namespace LemmaTree.Nat

/-- Toplananı maksimumdan dışarı alma (çarpımlı): `max x (y + (x * y)) = y + max x (x * y)` -/
theorem max_add_mul_eq_add_max_mul (x y : Nat) :
    max x (y + (x * y)) = y + max x (x * y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
