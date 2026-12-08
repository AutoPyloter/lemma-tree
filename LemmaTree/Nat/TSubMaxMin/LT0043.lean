/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0043 · x ile z arasında gizli simetri (max)

`x - (max x y - z) = z - (max y z - x)`

Günlük keşif 2026-12-09-gece3, aday 5. Mathlib taraması: yok.

---
id: LT-0043
name: LemmaTree.Nat.sub_max_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, simetri]
---
-/

namespace LemmaTree.Nat

/-- x ile z arasında gizli simetri (max): `x - (max x y - z) = z - (max y z - x)` -/
theorem sub_max_sub_symm (x y z : Nat) :
    x - (max x y - z) = z - (max y z - x) := by
  omega

end LemmaTree.Nat
