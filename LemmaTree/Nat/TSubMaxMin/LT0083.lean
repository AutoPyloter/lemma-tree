/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0083 · Toplam ile iç farkın maksimum biçimi

`x + (y - (x - z)) = max x (y + min x z)`

Günlük keşif 2026-12-09-gece13, aday 2. Mathlib taraması: yok.

---
id: LT-0083
name: LemmaTree.Nat.add_sub_sub_eq_max_add_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Toplam ile iç farkın maksimum biçimi: `x + (y - (x - z)) = max x (y + min x z)` -/
theorem add_sub_sub_eq_max_add_min (x y z : Nat) :
    x + (y - (x - z)) = max x (y + min x z) := by
  omega

end LemmaTree.Nat
