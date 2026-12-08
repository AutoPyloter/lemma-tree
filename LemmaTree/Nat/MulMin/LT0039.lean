/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0039 · Toplam, x sıfır değilse korunur

`x + min y (x * y) = (x + y) * min x 1`

Günlük keşif 2026-12-09-gece2, aday 3. Mathlib taraması: yok.

---
id: LT-0039
name: LemmaTree.Nat.add_min_mul_eq_add_mul_min_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, min]
---
-/

namespace LemmaTree.Nat

/-- Toplam, x sıfır değilse korunur: `x + min y (x * y) = (x + y) * min x 1` -/
theorem add_min_mul_eq_add_mul_min_one (x y : Nat) :
    x + min y (x * y) = (x + y) * min x 1 := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
