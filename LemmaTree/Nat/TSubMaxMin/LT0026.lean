/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0026 · Ortak eksilenli farkların minimumu

`min (x - y) (x - z) = (x - y) - (z - y)`

Günlük keşif 2026-12-09, aday 10. Mathlib taraması: yok.

---
id: LT-0026
name: LemmaTree.Nat.min_sub_sub_eq_sub_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Ortak eksilenli farkların minimumu: `min (x - y) (x - z) = (x - y) - (z - y)` -/
theorem min_sub_sub_eq_sub_sub_sub (x y z : Nat) :
    min (x - y) (x - z) = (x - y) - (z - y) := by
  omega

end LemmaTree.Nat
