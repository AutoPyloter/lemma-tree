import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-09-11 <no> --alan ... --ad ...

theorem aday_1 (x y z : Nat) : min (x + x) (y + min x z) = min (y + z) (x + min x y) := by omega
theorem aday_2 (x y z : Nat) : min (x + y) (z + min x y) = min (x + z) (y + min x z) := by omega
theorem aday_3 (x y : Nat) : min (x + x) (y + y) = min (x + x) (y + min x y) := by omega
theorem aday_4 (x y z : Nat) : min x (y + y) = min x (y + min y (x + z)) := by omega
theorem aday_5 (x y z : Nat) : min x (y + z) = min x (y + min z (x + x)) := by omega
theorem aday_6 (x y z : Nat) : min x (y + z) = min x (y + min z (x + y)) := by omega
