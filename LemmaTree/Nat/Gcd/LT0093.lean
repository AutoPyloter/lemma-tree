/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0093 · Toplam pozitif ⇔ EBOB pozitif

`min 1 (x + y) = min 1 (Nat.gcd x y)`

Keşif oturumu 2026-12-09-gece15; EBOB şablonuyla kanıtlandı, Mathlib'de bulunamadı.

---
id: LT-0093
name: LemmaTree.Nat.min_one_add_eq_min_one_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, min, pozitiflik]
---
-/

namespace LemmaTree.Nat

/-- Toplam pozitif ⇔ EBOB pozitif: `min 1 (x + y) = min 1 (Nat.gcd x y)` -/
theorem min_one_add_eq_min_one_gcd (x y : Nat) :
    min 1 (x + y) = min 1 (Nat.gcd x y) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
