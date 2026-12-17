/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Mod.LT0250
import LemmaTree.Nat.Mod.LT0179

/-!
# LT-0253 · min(x,y) mod y = x mod ebob(y, max(x,y))

`min x y % y = x % Nat.gcd y (max x y)`

LT-0250 (x mod max(x,y) = min(x,y) mod y) ile LT-0179 (x mod max(x,y) = x mod ebob(y, max(x,y))) birleştirilerek türetildi.

---
id: LT-0253
name: LemmaTree.Nat.min_mod_eq_mod_gcd_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-17
method: elle-turetim
mathlib: none
tags: [mod, min, gcd, turetim]
---
-/

namespace LemmaTree.Nat

/-- min(x,y) mod y = x mod ebob(y, max(x,y)): `min x y % y = x % Nat.gcd y (max x y)` -/
theorem min_mod_eq_mod_gcd_max (x y : Nat) :
    min x y % y = x % Nat.gcd y (max x y) := by
  rw [← mod_max_eq_min_mod, mod_max_eq_mod_gcd_max]

end LemmaTree.Nat
