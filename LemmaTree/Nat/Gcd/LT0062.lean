/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0062 · Toplamla EBOB'da çarpanı kaydırma

`Nat.gcd (x + y) (x * z) = Nat.gcd (x + y) (y * z)`

Keşif oturumu 2026-12-09-gcd1, aday 1; kanıt elle.

---
id: LT-0062
name: LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: none
tags: [gcd, toplam, mul]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da çarpanı kaydırma: `Nat.gcd (x + y) (x * z) = Nat.gcd (x + y) (y * z)` -/
theorem gcd_add_mul_left_eq_gcd_add_mul_right (x y z : Nat) :
    Nat.gcd (x + y) (x * z) = Nat.gcd (x + y) (y * z) := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    have h1 := Nat.gcd_dvd_left (x + y) (x * z)
    have h2 := Nat.gcd_dvd_right (x + y) (x * z)
    have e : y * z = (x + y) * z - x * z := by rw [Nat.add_mul, Nat.add_sub_cancel_left]
    rw [e]; exact Nat.dvd_sub (Dvd.dvd.mul_right h1 z) h2
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    have h1 := Nat.gcd_dvd_left (x + y) (y * z)
    have h2 := Nat.gcd_dvd_right (x + y) (y * z)
    have e : x * z = (x + y) * z - y * z := by rw [Nat.add_mul, Nat.add_sub_cancel]
    rw [e]; exact Nat.dvd_sub (Dvd.dvd.mul_right h1 z) h2

end LemmaTree.Nat
