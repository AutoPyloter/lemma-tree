import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-09-12 <no> --alan ... --ad ...

theorem aday_1 (x y z : Nat) : max (x + x) (y + max x z) = max (y + z) (x + max x y) := by omega
theorem aday_2 (x y z : Nat) : max (x + y) (z + max x y) = max (x + z) (y + max x z) := by omega
theorem aday_3 (x y z : Nat) : x + max x (y + z) = max y (x + max x (y + z)) := by omega
theorem aday_4 (x y z : Nat) : x + max y (x + z) = max z (x + max y (x + z)) := by omega
theorem aday_5 (x y z : Nat) : x + max y (z + z) = max z (x + max y (z + z)) := by omega
theorem aday_6 (x y : Nat) : max (x + x) (y + y) = max (x + x) (y + max x y) := by omega
