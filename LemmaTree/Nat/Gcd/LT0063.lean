/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0063 · Mutlak fark = iki yönlü kesik farkların EBOB'u

`(x - y) + (y - x) = Nat.gcd (x - y) (y - x)`

Keşif motoru (`+ - gcd`, sabitler 0 1) çıktısında; kanıt elle. İki farktan biri hep 0 olduğu için EBOB diğerine eşittir.

---
id: LT-0063
name: LemmaTree.Nat.sub_add_sub_eq_gcd_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, tsub, mutlak-fark]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark = iki yönlü kesik farkların EBOB'u: `(x - y) + (y - x) = Nat.gcd (x - y) (y - x)` -/
theorem sub_add_sub_eq_gcd_sub_sub (x y : Nat) :
    (x - y) + (y - x) = Nat.gcd (x - y) (y - x) := by
  rcases Nat.le_total x y with h | h <;> simp [Nat.sub_eq_zero_of_le h]

end LemmaTree.Nat
