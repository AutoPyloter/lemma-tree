import Mathlib

-- Günlük keşif adayları. Bu dosya kütüphanenin parçası DEĞİLDİR.
-- Terfi: python scripts/lt.py terfi 2026-12-24-7 <no> --alan ... --ad ...

theorem aday_1 (x y : Nat) : x * (y - x) = min x y * (y - x) := by grind
