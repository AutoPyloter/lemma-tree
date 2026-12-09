/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0075 · Kırpılmış toplamı farkla yazma

`min x (y + (x - z)) = x - (min x z - y)`

Günlük keşif 2026-12-09-gece11, aday 1. Mathlib taraması: yok.

---
id: LT-0075
name: LemmaTree.Nat.min_add_sub_eq_sub_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış toplamı farkla yazma: `min x (y + (x - z)) = x - (min x z - y)` -/
theorem min_add_sub_eq_sub_min_sub (x y z : Nat) :
    min x (y + (x - z)) = x - (min x z - y) := by
  omega

end LemmaTree.Nat
