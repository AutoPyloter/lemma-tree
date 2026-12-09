/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0095 · Bir ile kırpılmış EBOB'da öteleme

`Nat.gcd x (max y 1) = Nat.gcd (x + y) (max y 1)`

Keşif oturumu 2026-12-09-gece9, aday 6; EBOB şablonuyla kanıtlandı, Mathlib'de bulunamadı.

---
id: LT-0095
name: LemmaTree.Nat.gcd_max_one_eq_gcd_add_max_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, max, öteleme]
---
-/

namespace LemmaTree.Nat

/-- Bir ile kırpılmış EBOB'da öteleme: `Nat.gcd x (max y 1) = Nat.gcd (x + y) (max y 1)` -/
theorem gcd_max_one_eq_gcd_add_max_one (x y : Nat) :
    Nat.gcd x (max y 1) = Nat.gcd (x + y) (max y 1) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
