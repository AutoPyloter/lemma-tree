import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-09-2 <no> --alan ... --ad ...

theorem aday_1 (x y : Nat) : (x - y) + (1 - x) = max (x - y) (1 - x) := by omega
theorem aday_2 (x y z : Nat) : x + (y - z) = max x ((x + y) - z) := by omega
theorem aday_3 (x y z : Nat) : x + (y - z) = (x + max y z) - z := by omega
theorem aday_4 (x y : Nat) : x - (x - y) = x - (max x 1 - y) := by omega
theorem aday_5 (x y : Nat) : x - (y - x) = x - (y - max x 1) := by omega
theorem aday_6 (x y : Nat) : x - (y - x) = x - (max y 1 - x) := by omega
theorem aday_7 (x y : Nat) : max x (1 - y) = max x (1 - (x + y)) := by omega
theorem aday_8 (x y : Nat) : max x (1 - y) = max x (1 - (y - x)) := by omega
theorem aday_9 (x y : Nat) : max 1 (x + y) = max (x + y) (1 - x) := by omega
theorem aday_10 (x y : Nat) : max x 1 - y = max x (1 - y) - y := by omega
theorem aday_11 (x y z : Nat) : x - (y + z) = (x - y) - z := by omega
theorem aday_12 (x y z : Nat) : x + y = max (x + y) (x - z) := by omega
