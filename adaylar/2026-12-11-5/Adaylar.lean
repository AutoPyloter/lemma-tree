import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-11-5 <no> --alan ... --ad ...

theorem aday_5 (x y z : Nat) : x % y = (x + (y * z)) % y := by (simp [Nat.gcd_comm, Nat.gcd_left_comm, Nat.gcd_assoc, Nat.gcd_mul_left, Nat.gcd_mul_right, Nat.gcd_add_self_right, Nat.gcd_add_self_left, Nat.gcd_self_add_right, Nat.gcd_self_add_left, Nat.gcd_add_mul_right_right, Nat.gcd_mul_left_left, Nat.gcd_mul_right_left]; done)
