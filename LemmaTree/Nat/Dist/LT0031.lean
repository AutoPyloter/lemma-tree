/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0021

/-!
# LT-0031 · Mutlak fark büyük sayıyı aşamaz

`(x - y) + (y - x) ≤ max x y`

LT-0021: mutlak fark = max − min ≤ max.

---
id: LT-0031
name: LemmaTree.Nat.dist_le_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mutlak-fark, eşitsizlik, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark büyük sayıyı aşamaz: `(x - y) + (y - x) ≤ max x y` -/
theorem dist_le_max (x y : Nat) :
    (x - y) + (y - x) ≤ max x y := by
  rw [sub_add_sub_eq_max_sub_min_self]
  omega

end LemmaTree.Nat
