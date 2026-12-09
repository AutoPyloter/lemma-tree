/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0082 · Maksimumdaki fazlalığı minimumla yazma

`max x (y + (x - z)) = x + (y - min x z)`

Günlük keşif 2026-12-09-gece13, aday 1. Mathlib taraması: yok.

---
id: LT-0082
name: LemmaTree.Nat.max_add_sub_eq_add_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Maksimumdaki fazlalığı minimumla yazma: `max x (y + (x - z)) = x + (y - min x z)` -/
theorem max_add_sub_eq_add_sub_min (x y z : Nat) :
    max x (y + (x - z)) = x + (y - min x z) := by
  omega

end LemmaTree.Nat
