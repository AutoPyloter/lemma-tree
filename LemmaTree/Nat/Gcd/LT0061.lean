/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0061 · EBOB'da çift kayma: gcd(2x, x+y) = gcd(x+y, 2y)

`Nat.gcd (x + x) (x + y) = Nat.gcd (x + y) (y + y)`

Keşif oturumu 2026-12-09-gcd1, aday 3; kanıt elle (bölünebilirlik antisimetrisi).

---
id: LT-0061
name: LemmaTree.Nat.gcd_add_self_add_eq_gcd_add_add_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, toplam]
---
-/

namespace LemmaTree.Nat

/-- EBOB'da çift kayma: gcd(2x, x+y) = gcd(x+y, 2y): `Nat.gcd (x + x) (x + y) = Nat.gcd (x + y) (y + y)` -/
theorem gcd_add_self_add_eq_gcd_add_add_self (x y : Nat) :
    Nat.gcd (x + x) (x + y) = Nat.gcd (x + y) (y + y) := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_right _ _)
    have h1 := Nat.gcd_dvd_left (x + x) (x + y)
    have h2 := Nat.gcd_dvd_right (x + x) (x + y)
    have e : y + y = (x + y) + (x + y) - (x + x) := by omega
    rw [e]; exact Nat.dvd_sub (Nat.dvd_add h2 h2) h1
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_left _ _)
    have h1 := Nat.gcd_dvd_left (x + y) (y + y)
    have h2 := Nat.gcd_dvd_right (x + y) (y + y)
    have e : x + x = (x + y) + (x + y) - (y + y) := by omega
    rw [e]; exact Nat.dvd_sub (Nat.dvd_add h1 h1) h2

end LemmaTree.Nat
