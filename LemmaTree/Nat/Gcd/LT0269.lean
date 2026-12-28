/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0269 · ebob(x, min(x,y)) = ebob(min(x,y), x mod y)

`Nat.gcd x (min x y) = Nat.gcd (min x y) (x % y)`

Öklid adımının (`Nat.gcd_rec`) min'li, her x ve y için geçerli biçimi: x < y iken iki yan da x olur. Günlük keşif 2026-12-26-4'ün 1. adayıydı; keşif motoru buldu, otomatik taktikler kanıtlayamadı, kanıtı bakım turunda yapay zekâ yazdı.

---
id: LT-0269
name: LemmaTree.Nat.gcd_min_eq_gcd_min_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-28
method: karisik
mathlib: none
tags: [gcd, min, mod]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, min(x,y)) = ebob(min(x,y), x mod y): `Nat.gcd x (min x y) = Nat.gcd (min x y) (x % y)` -/
theorem gcd_min_eq_gcd_min_mod (x y : Nat) :
    Nat.gcd x (min x y) = Nat.gcd (min x y) (x % y) := by
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h, Nat.gcd_self]
    rcases Nat.lt_or_eq_of_le h with h1 | h1
    · rw [Nat.mod_eq_of_lt h1, Nat.gcd_self]
    · rw [h1, Nat.mod_self, Nat.gcd_zero_right]
  · rw [Nat.min_eq_right h, Nat.gcd_comm x y, Nat.gcd_comm y (x % y)]
    exact Nat.gcd_rec y x

end LemmaTree.Nat
