/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0179 · x mod max(x,y) = x mod ebob(y, max(x,y))

`x % max x y = x % Nat.gcd y (max x y)`

GitHub keşif oturumlarından gelen açık varsayımdı (100 bin sayısal test). Kanıt motoru v3 otomatik kanıtladı; dosyadaki kanıt v3 taktiklerini sırayla dener. Sadelik filtresinden geçti. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0179
name: LemmaTree.Nat.mod_max_eq_mod_gcd_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kanit-motoru-v3
mathlib: none
tags: [v3, otomatik-kanit]
---
-/

namespace LemmaTree.Nat

/-- x mod max(x,y) = x mod ebob(y, max(x,y)): `x % max x y = x % Nat.gcd y (max x y)` -/
theorem mod_max_eq_mod_gcd_max (x y : Nat) :
    x % max x y = x % Nat.gcd y (max x y) := by
  first
  | grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]
  | (rcases Nat.eq_zero_or_pos x with hx | hx <;> rcases Nat.eq_zero_or_pos y with hy | hy) <;> (try simp_all) <;> grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]
  | (simp only [min_def, max_def] <;> split_ifs <;> grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two])
  | (rcases Nat.lt_or_ge x y with hxy | hxy) <;> grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]
  | (rcases Nat.eq_zero_or_pos (max x y) with hd0 | hd0 <;> rcases Nat.eq_zero_or_pos (Nat.gcd y (max x y)) with hd1 | hd1) <;> (try simp_all) <;> (try have := Nat.mod_lt x hd0) <;> (try have := Nat.mod_lt y hd0) <;> (try have := Nat.mod_lt x hd1) <;> (try have := Nat.mod_lt y hd1) <;> grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]
  | omega
  | ring
  | grind
  | (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))
  | (simp [Nat.gcd_comm, Nat.gcd_left_comm, Nat.gcd_assoc, Nat.gcd_mul_left, Nat.gcd_mul_right, Nat.gcd_add_self_right, Nat.gcd_add_self_left, Nat.gcd_self_add_right, Nat.gcd_self_add_left, Nat.gcd_add_mul_right_right, Nat.gcd_mul_left_left, Nat.gcd_mul_right_left]; done)
  | (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)
  | (simp [Nat.lcm_comm, Nat.lcm_assoc, Nat.lcm_self, Nat.lcm_zero_left, Nat.lcm_zero_right, Nat.lcm_one_left, Nat.lcm_one_right, Nat.mod_self, Nat.mod_mod_self, Nat.add_mod, Nat.mul_mod, Nat.mod_mod_of_dvd]; done)
  | (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> simp_all [min_def, max_def, Nat.gcd_comm, Nat.gcd_mul_left, Nat.gcd_mul_right] <;> (try split_ifs) <;> (first | omega | (simp_all) | (apply Nat.gcd_pos_of_pos_left; omega) | grind))

end LemmaTree.Nat
