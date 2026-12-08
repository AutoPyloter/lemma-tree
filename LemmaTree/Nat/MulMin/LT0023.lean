/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0023 · Çapraz simetri: x·min(y, yz) = y·min(x, xz)

`x * min y (y * z) = y * min x (x * z)`

Günlük keşif 2026-12-09, aday 8. Mathlib taraması: yok.

---
id: LT-0023
name: LemmaTree.Nat.mul_min_mul_self_comm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- Çapraz simetri: x·min(y, yz) = y·min(x, xz): `x * min y (y * z) = y * min x (x * z)` -/
theorem mul_min_mul_self_comm (x y z : Nat) :
    x * min y (y * z) = y * min x (x * z) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
