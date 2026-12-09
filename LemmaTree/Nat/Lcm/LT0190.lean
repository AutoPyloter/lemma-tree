/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0190 · EBOB, max'ın böleni

`max x y = Nat.lcm (max x y) (Nat.gcd x y)`

Verime göre seçilen keşif oturumu (max, ebob, ekok, π) buldu; kanıt motoru v3 otomatik kanıtladı. Sadelik filtrelerinden geçti. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0190
name: LemmaTree.Nat.max_eq_lcm_max_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kanit-motoru-v3
mathlib: none
tags: [ekok, ebob, max]
---
-/

namespace LemmaTree.Nat

/-- EBOB, max'ın böleni: `max x y = Nat.lcm (max x y) (Nat.gcd x y)` -/
theorem max_eq_lcm_max_gcd (x y : Nat) :
    max x y = Nat.lcm (max x y) (Nat.gcd x y) := by
  grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]

end LemmaTree.Nat
