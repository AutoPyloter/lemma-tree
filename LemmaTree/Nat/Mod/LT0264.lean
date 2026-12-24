/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Mod.LT0250
import LemmaTree.Nat.Mod.LT0251

/-!
# LT-0264 · x mod max(x,y) + x mod min(x,y) = x mod y

`x % max x y + x % min x y = x % y`

LT-0250 (x mod max(x,y) = min(x,y) mod y) ile LT-0251 (x mod min(x,y) = max(x,y) mod y) toplanarak türetildi. min ve max'tan biri x, öbürü y olduğu için toplamdaki y mod y terimi düşer: `min_add_max`'ın mod karşılığı.

---
id: LT-0264
name: LemmaTree.Nat.mod_max_add_mod_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-24
method: elle-turetim
mathlib: none
tags: [mod, max, min, turetim]
---
-/

namespace LemmaTree.Nat

/-- x mod max(x,y) + x mod min(x,y) = x mod y: `x % max x y + x % min x y = x % y` -/
theorem mod_max_add_mod_min (x y : Nat) :
    x % max x y + x % min x y = x % y := by
  rw [mod_max_eq_min_mod, mod_min_eq_max_mod]
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h, Nat.max_eq_right h, Nat.mod_self, Nat.add_zero]
  · rw [Nat.min_eq_right h, Nat.max_eq_left h, Nat.mod_self, Nat.zero_add]

end LemmaTree.Nat
