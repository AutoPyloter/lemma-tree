/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0011
import LemmaTree.Nat.TSubMaxMin.LT0044

/-!
# LT-0058 · Ardışık farkın iki maksimumla yazılışı

`(x - y) - (z - y) = max x y - max y z`

İki ayrı keşif oturumunda bulunan LT-0011 ve LT-0044 birleştirilerek elde edilir.

---
id: LT-0058
name: LemmaTree.Nat.sub_sub_sub_eq_max_sub_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Ardışık farkın iki maksimumla yazılışı: `(x - y) - (z - y) = max x y - max y z` -/
theorem sub_sub_sub_eq_max_sub_max (x y z : Nat) :
    (x - y) - (z - y) = max x y - max y z := by
  rw [← sub_max_eq_sub_sub_sub, sub_max_eq_max_sub_max]

end LemmaTree.Nat
