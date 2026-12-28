/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0267 · x mod min(x,y) = x mod ebob(y, min(x,y))

`x % min x y = x % Nat.gcd y (min x y)`

Günlük keşif 2026-12-26-4, aday 2. Mathlib taraması: yok.

---
id: LT-0267
name: LemmaTree.Nat.mod_min_eq_mod_gcd_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-28
method: kesif-motoru-v1
mathlib: none
tags: [mod, min, gcd]
---
-/

namespace LemmaTree.Nat

/-- x mod min(x,y) = x mod ebob(y, min(x,y)): `x % min x y = x % Nat.gcd y (min x y)` -/
theorem mod_min_eq_mod_gcd_min (x y : Nat) :
    x % min x y = x % Nat.gcd y (min x y) := by
  grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]

end LemmaTree.Nat
