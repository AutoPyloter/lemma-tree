/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0266 · ekok(x,y) = ekok(max(x,y), min(x,y))

`Nat.lcm x y = Nat.lcm (max x y) (min x y)`

Günlük keşif 2026-12-28, aday 2. Mathlib taraması: yok.

---
id: LT-0266
name: LemmaTree.Nat.lcm_eq_lcm_max_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-28
method: kesif-motoru-v1
mathlib: none
tags: [lcm, max, min]
---
-/

namespace LemmaTree.Nat

/-- ekok(x,y) = ekok(max(x,y), min(x,y)): `Nat.lcm x y = Nat.lcm (max x y) (min x y)` -/
theorem lcm_eq_lcm_max_min (x y : Nat) :
    Nat.lcm x y = Nat.lcm (max x y) (min x y) := by
  grind

end LemmaTree.Nat
