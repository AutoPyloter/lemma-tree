/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0053 · x ile y arasında gizli simetri (toplamlı)

`max x (y + (x - z)) = max y (x + (y - z))`

Günlük keşif 2026-12-09-gece7, aday 2. Mathlib taraması: yok.

---
id: LT-0053
name: LemmaTree.Nat.max_add_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, simetri]
---
-/

namespace LemmaTree.Nat

/-- x ile y arasında gizli simetri (toplamlı): `max x (y + (x - z)) = max y (x + (y - z))` -/
theorem max_add_sub_symm (x y z : Nat) :
    max x (y + (x - z)) = max y (x + (y - z)) := by
  omega

end LemmaTree.Nat
