import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-16-9 <no> --alan ... --ad ...

theorem aday_2 (x y : Nat) : min x (x * y) = Nat.lcm x (min x (x * y)) := by (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)
theorem aday_3 (x y z : Nat) : x * y = Nat.lcm (x * y) (Nat.gcd x z) := by grind [Nat.mod_lt, Nat.mod_le, Nat.mod_eq_of_lt, Nat.mod_mod_of_dvd, Nat.mod_self, Nat.zero_mod, Nat.add_mod_right, Nat.add_mul_mod_self_left, Nat.mul_mod_right, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_lcm_left, Nat.dvd_lcm_right, Nat.gcd_eq_left, Nat.gcd_eq_right, Nat.lcm_eq_left, Nat.lcm_eq_right, Nat.le_of_dvd, Nat.gcd_pos_of_pos_left, Nat.lcm_pos, Nat.gcd_self_sub_right, Nat.gcd_add_mul_left_right, Nat.totient_le, Nat.totient_lt, Nat.totient_pos, Nat.totient_dvd_of_dvd, Nat.totient_eq_one_iff, Nat.totient_two]
theorem aday_4 (x y : Nat) : x * y = Nat.lcm (min x y) (x * y) := by (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)
theorem aday_5 (x y : Nat) : x * y = Nat.gcd x y * Nat.lcm x y := by (simp [Nat.gcd_comm, Nat.gcd_left_comm, Nat.gcd_assoc, Nat.gcd_mul_left, Nat.gcd_mul_right, Nat.gcd_add_self_right, Nat.gcd_add_self_left, Nat.gcd_self_add_right, Nat.gcd_self_add_left, Nat.gcd_add_mul_right_right, Nat.gcd_mul_left_left, Nat.gcd_mul_right_left]; done)
