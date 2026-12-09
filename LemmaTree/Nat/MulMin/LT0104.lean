/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0104 · Kırpılmış farkta x ile y simetrisi

`min x (y - (y * z)) = min y (x - (x * z))`

Günlük keşif 2026-12-09, aday 5. Mathlib taraması: yok.

---
id: LT-0104
name: LemmaTree.Nat.min_sub_mul_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış farkta x ile y simetrisi: `min x (y - (y * z)) = min y (x - (x * z))` -/
theorem min_sub_mul_symm (x y z : Nat) :
    min x (y - (y * z)) = min y (x - (x * z)) := by
  omega

end LemmaTree.Nat
