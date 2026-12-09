/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0094 · EBOB'un pozitifliğinde min yerine çarpım

`min 1 (Nat.gcd x (min y z)) = min 1 (Nat.gcd x (y * z))`

Keşif oturumu 2026-12-09-gcd4, aday 1; EBOB şablonuyla kanıtlandı, Mathlib'de bulunamadı.

---
id: LT-0094
name: LemmaTree.Nat.min_one_gcd_min_eq_min_one_gcd_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, min, mul, pozitiflik]
---
-/

namespace LemmaTree.Nat

/-- EBOB'un pozitifliğinde min yerine çarpım: `min 1 (Nat.gcd x (min y z)) = min 1 (Nat.gcd x (y * z))` -/
theorem min_one_gcd_min_eq_min_one_gcd_mul (x y z : Nat) :
    min 1 (Nat.gcd x (min y z)) = min 1 (Nat.gcd x (y * z)) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
