/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0064 · EBOB sıralamaya bakmaz: gcd(x,y) = gcd(max, min)

`Nat.gcd x y = Nat.gcd (max x y) (min x y)`

Keşif motoru (`max min gcd`) çıktısında; kanıt elle.

---
id: LT-0064
name: LemmaTree.Nat.gcd_eq_gcd_max_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, max, min]
---
-/

namespace LemmaTree.Nat

/-- EBOB sıralamaya bakmaz: gcd(x,y) = gcd(max, min): `Nat.gcd x y = Nat.gcd (max x y) (min x y)` -/
theorem gcd_eq_gcd_max_min (x y : Nat) :
    Nat.gcd x y = Nat.gcd (max x y) (min x y) := by
  rcases Nat.le_total x y with h | h
  · rw [Nat.max_eq_right h, Nat.min_eq_left h, Nat.gcd_comm]
  · rw [Nat.max_eq_left h, Nat.min_eq_right h]

end LemmaTree.Nat
