/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0040 · Karelerin minimumu = minimumun karesi

`min (x * x) (y * y) = min x y * min x y`

Günlük keşif 2026-12-09-gece2, aday 6. Mathlib taraması: yok.

---
id: LT-0040
name: LemmaTree.Nat.min_mul_self_eq_min_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, min]
---
-/

namespace LemmaTree.Nat

/-- Karelerin minimumu = minimumun karesi: `min (x * x) (y * y) = min x y * min x y` -/
theorem min_mul_self_eq_min_mul_min (x y : Nat) :
    min (x * x) (y * y) = min x y * min x y := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
