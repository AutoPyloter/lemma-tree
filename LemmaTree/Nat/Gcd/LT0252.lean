/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0178
import LemmaTree.Nat.Mod.LT0251

/-!
# LT-0252 · ebob(x, x mod y) = ebob(x, x mod min(x,y))

`Nat.gcd x (x % y) = Nat.gcd x (x % min x y)`

LT-0178 (ebob(x, x mod y) = ebob(x, max(x,y) mod y)) ile LT-0251 (x mod min(x,y) = max(x,y) mod y) birleştirilerek türetildi: max'lı ara biçim ortadan kalkar.

---
id: LT-0252
name: LemmaTree.Nat.gcd_mod_eq_gcd_mod_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-17
method: elle-turetim
mathlib: none
tags: [gcd, mod, min, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, x mod y) = ebob(x, x mod min(x,y)): `Nat.gcd x (x % y) = Nat.gcd x (x % min x y)` -/
theorem gcd_mod_eq_gcd_mod_min (x y : Nat) :
    Nat.gcd x (x % y) = Nat.gcd x (x % min x y) := by
  rw [gcd_mod_eq_gcd_max_mod, mod_min_eq_max_mod]

end LemmaTree.Nat
