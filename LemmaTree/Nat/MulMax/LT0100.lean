/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0100 · x·(x−y) = (x−y)·max(x,y)

`x * (x - y) = (x - y) * max x y`

Günlük keşif 2026-12-09-gece3, aday 12. Mathlib taraması: yok.

---
id: LT-0100
name: LemmaTree.Nat.mul_sub_eq_sub_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, max]
---
-/

namespace LemmaTree.Nat

/-- x·(x−y) = (x−y)·max(x,y): `x * (x - y) = (x - y) * max x y` -/
theorem mul_sub_eq_sub_mul_max (x y : Nat) :
    x * (x - y) = (x - y) * max x y := by
  grind

end LemmaTree.Nat
