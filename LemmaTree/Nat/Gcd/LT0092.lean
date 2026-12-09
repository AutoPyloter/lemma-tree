/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0092 · EBOB = gcd(toplam, minimum)

`Nat.gcd x y = Nat.gcd (x + y) (min x y)`

Keşif oturumu 2026-12-09-gece15, aday 12; EBOB şablonuyla kanıtlandı, Mathlib'de bulunamadı.

---
id: LT-0092
name: LemmaTree.Nat.gcd_eq_gcd_add_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, min, toplam]
---
-/

namespace LemmaTree.Nat

/-- EBOB = gcd(toplam, minimum): `Nat.gcd x y = Nat.gcd (x + y) (min x y)` -/
theorem gcd_eq_gcd_add_min (x y : Nat) :
    Nat.gcd x y = Nat.gcd (x + y) (min x y) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
