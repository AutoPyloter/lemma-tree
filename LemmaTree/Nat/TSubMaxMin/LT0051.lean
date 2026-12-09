/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0051 · Üç katlı kesik fark

`x - (y - (z - x)) = min x (max x z - y)`

Günlük keşif 2026-12-09-gece6, aday 2. Mathlib taraması: yok.

---
id: LT-0051
name: LemmaTree.Nat.sub_sub_sub_eq_min_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Üç katlı kesik fark: `x - (y - (z - x)) = min x (max x z - y)` -/
theorem sub_sub_sub_eq_min_max_sub (x y z : Nat) :
    x - (y - (z - x)) = min x (max x z - y) := by
  omega

end LemmaTree.Nat
