import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-09-4 <no> --alan ... --ad ...

theorem aday_1 (x y z : Nat) : x - y = x - min y (x + z) := by omega
theorem aday_2 (x y z : Nat) : x - y = min (x - y) (x + z) := by omega
theorem aday_3 (x y : Nat) : min x y = min x (y + (y - x)) := by omega
theorem aday_4 (x y : Nat) : min x y = (x + y) - max x y := by omega
theorem aday_5 (x y : Nat) : x - y = min x (x - y) := by omega
theorem aday_6 (x y : Nat) : x - y = x - min x y := by omega
theorem aday_7 (x y : Nat) : x - y = max x y - y := by omega
theorem aday_8 (x y : Nat) : max x y = x + (y - x) := by omega
theorem aday_9 (x y : Nat) : min x y = x - (x - y) := by omega
