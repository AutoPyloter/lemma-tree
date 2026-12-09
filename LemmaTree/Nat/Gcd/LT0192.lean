/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0192 · ebob(x, y) = ebob(x, max(y, x−y))

`Nat.gcd x y = Nat.gcd x (max y (x - y))`

Verime göre seçilen keşif oturumu (−, max, ebob, φ) buldu; kanıt motoru v3 otomatik kanıtladı. Sadelik filtrelerinden geçti. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0192
name: LemmaTree.Nat.gcd_eq_gcd_max_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kanit-motoru-v3
mathlib: none
tags: [ebob, max, tsub]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, y) = ebob(x, max(y, x−y)): `Nat.gcd x y = Nat.gcd x (max y (x - y))` -/
theorem gcd_eq_gcd_max_tsub (x y : Nat) :
    Nat.gcd x y = Nat.gcd x (max y (x - y)) := by
  grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]

end LemmaTree.Nat
