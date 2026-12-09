/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0048 · Kare ile kıstırma

`max x (min y (x * x)) = min (x * x) (max x y)`

Günlük keşif 2026-12-09-gece5, aday 4. Mathlib taraması: yok.

---
id: LT-0048
name: LemmaTree.Nat.max_min_mul_self_eq_min_mul_self_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Kare ile kıstırma: `max x (min y (x * x)) = min (x * x) (max x y)` -/
theorem max_min_mul_self_eq_min_mul_self_max (x y : Nat) :
    max x (min y (x * x)) = min (x * x) (max x y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
