/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0044 · Maksimumdan çıkarmayı ardışık farka açma

`x - max y z = (x - y) - (z - y)`

Günlük keşif 2026-12-09-gece3, aday 9. Mathlib taraması: yok.

---
id: LT-0044
name: LemmaTree.Nat.sub_max_eq_sub_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Maksimumdan çıkarmayı ardışık farka açma: `x - max y z = (x - y) - (z - y)` -/
theorem sub_max_eq_sub_sub_sub (x y z : Nat) :
    x - max y z = (x - y) - (z - y) := by
  omega

end LemmaTree.Nat
