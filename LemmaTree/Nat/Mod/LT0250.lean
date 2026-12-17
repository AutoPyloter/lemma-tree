/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0250 · x mod max(x,y) = min(x,y) mod y

`x % max x y = min x y % y`

Günlük keşif 2026-12-16-7, aday 4. Mathlib taraması: yok.

---
id: LT-0250
name: LemmaTree.Nat.mod_max_eq_min_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-17
method: kesif-motoru-v1
mathlib: none
tags: [mod, max, min]
---
-/

namespace LemmaTree.Nat

/-- x mod max(x,y) = min(x,y) mod y: `x % max x y = min x y % y` -/
theorem mod_max_eq_min_mod (x y : Nat) :
    x % max x y = min x y % y := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
