/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0042 · Çapraz simetri (max): x·max(y, yz) = y·max(x, xz)

`x * max y (y * z) = y * max x (x * z)`

Günlük keşif 2026-12-09-gece3, aday 4. Mathlib taraması: yok.

---
id: LT-0042
name: LemmaTree.Nat.mul_max_mul_self_comm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max, simetri]
---
-/

namespace LemmaTree.Nat

/-- Çapraz simetri (max): x·max(y, yz) = y·max(x, xz): `x * max y (y * z) = y * max x (x * z)` -/
theorem mul_max_mul_self_comm (x y z : Nat) :
    x * max y (y * z) = y * max x (x * z) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
