/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0106 · Kırpılmış fark, sıfır-bir anahtarıyla

`min x (y - (y * z)) = min x y * (1 - z)`

Günlük keşif 2026-12-09-gece14, aday 5. Mathlib taraması: yok.

---
id: LT-0106
name: LemmaTree.Nat.min_sub_mul_eq_min_mul_one_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış fark, sıfır-bir anahtarıyla: `min x (y - (y * z)) = min x y * (1 - z)` -/
theorem min_sub_mul_eq_min_mul_one_sub (x y z : Nat) :
    min x (y - (y * z)) = min x y * (1 - z) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
