import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2027-01-01-10 <no> --alan ... --ad ...

theorem aday_4 (x y z : Nat) : (x - (y - z)) % (z - y) = (x % (z - y)) - (y - z) := by grind
theorem aday_5 (x y z : Nat) : (x % (y - z)) % (z - y) = (x % (z - y)) % (y - z) := by grind
