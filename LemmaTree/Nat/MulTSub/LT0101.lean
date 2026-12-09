/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0101 · Kareden çıkarmayı toplama çevirme

`x - ((y * y) - y) = (x + y) - (y * y)`

Günlük keşif 2026-12-09-gece7, aday 10. Mathlib taraması: yok.

---
id: LT-0101
name: LemmaTree.Nat.sub_mul_self_sub_eq_add_sub_mul_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, kare]
---
-/

namespace LemmaTree.Nat

/-- Kareden çıkarmayı toplama çevirme: `x - ((y * y) - y) = (x + y) - (y * y)` -/
theorem sub_mul_self_sub_eq_add_sub_mul_self (x y : Nat) :
    x - ((y * y) - y) = (x + y) - (y * y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
