import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-25-9 <no> --alan ... --ad ...

theorem aday_2 (x : Nat) : Nat.minFac x = Nat.minFac (x * (x % Nat.minFac 0)) := by (first | grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left] | ((rcases Nat.lt_or_ge x 2 with hx | hx) <;> grind [Nat.minFac_dvd, Nat.minFac_pos, Nat.minFac_le, Nat.minFac_prime, Nat.minFac_le_of_dvd, Nat.Prime.two_le, Nat.Prime.eq_one_or_self_of_dvd, Nat.minFac_eq_one_iff, Nat.minFac_eq_two_iff, Nat.monotone_primeCounting, Nat.gcd_dvd_left, Nat.gcd_dvd_right, Nat.dvd_mul_right, Nat.dvd_mul_left]))
