/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0074 · x ile y arasında gizli simetri (min'li)

`x + (y - min x z) = y + (x - min y z)`

Günlük keşif 2026-12-09-gece11, aday 2. Mathlib taraması: yok.

---
id: LT-0074
name: LemmaTree.Nat.add_sub_min_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- x ile y arasında gizli simetri (min'li): `x + (y - min x z) = y + (x - min y z)` -/
theorem add_sub_min_symm (x y z : Nat) :
    x + (y - min x z) = y + (x - min y z) := by
  omega

end LemmaTree.Nat
