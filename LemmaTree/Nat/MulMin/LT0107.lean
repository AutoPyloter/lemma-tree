/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0107 · Kırpılmış çarpımda x ile y simetrisi

`min x (x * (y - x)) = min x (y * (y - x))`

Günlük keşif 2026-12-09-gece8, aday 1. Mathlib taraması: yok.

---
id: LT-0107
name: LemmaTree.Nat.min_mul_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış çarpımda x ile y simetrisi: `min x (x * (y - x)) = min x (y * (y - x))` -/
theorem min_mul_sub_symm (x y : Nat) :
    min x (x * (y - x)) = min x (y * (y - x)) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
