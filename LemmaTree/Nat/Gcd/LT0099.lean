/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0099 · Maksimum ve EBOB, çarpımla

`max x (Nat.gcd x y) = Nat.gcd x (max y (x * y))`

Günlük keşif 2026-12-09-gece12, aday 2. Mathlib taraması: yok.

---
id: LT-0099
name: LemmaTree.Nat.max_gcd_eq_gcd_max_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, max, mul]
---
-/

namespace LemmaTree.Nat

/-- Maksimum ve EBOB, çarpımla: `max x (Nat.gcd x y) = Nat.gcd x (max y (x * y))` -/
theorem max_gcd_eq_gcd_max_mul (x y : Nat) :
    max x (Nat.gcd x y) = Nat.gcd x (max y (x * y)) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
