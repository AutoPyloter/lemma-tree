/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0105 · Kırpılmış farkı dışarı alma

`min x (y - (y * z)) = min x y - (x * z)`

Günlük keşif 2026-12-09, aday 6. Mathlib taraması: yok.

---
id: LT-0105
name: LemmaTree.Nat.min_sub_mul_eq_min_sub_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış farkı dışarı alma: `min x (y - (y * z)) = min x y - (x * z)` -/
theorem min_sub_mul_eq_min_sub_mul (x y z : Nat) :
    min x (y - (y * z)) = min x y - (x * z) := by
  omega

end LemmaTree.Nat
