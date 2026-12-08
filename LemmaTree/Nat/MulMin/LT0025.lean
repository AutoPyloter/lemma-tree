/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0025 · Çift kırpmada çarpanı değiştirme

`min x (min y (x * z)) = min x (min y (y * z))`

Günlük keşif 2026-12-09, aday 4. Mathlib taraması: yok.

---
id: LT-0025
name: LemmaTree.Nat.min_min_mul_eq_min_min_mul_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Çift kırpmada çarpanı değiştirme: `min x (min y (x * z)) = min x (min y (y * z))` -/
theorem min_min_mul_eq_min_min_mul_self (x y z : Nat) :
    min x (min y (x * z)) = min x (min y (y * z)) := by
  (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> rcases Nat.eq_zero_or_pos z with rfl | hz <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> (first | omega | nlinarith [Nat.mul_le_mul_left x (Nat.zero_le x), Nat.mul_le_mul_left x (Nat.zero_le y), Nat.mul_le_mul_left x (Nat.zero_le z), Nat.mul_le_mul_left y (Nat.zero_le x), Nat.mul_le_mul_left y (Nat.zero_le y), Nat.mul_le_mul_left y (Nat.zero_le z), Nat.mul_le_mul_left z (Nat.zero_le x), Nat.mul_le_mul_left z (Nat.zero_le y), Nat.mul_le_mul_left z (Nat.zero_le z)]))

end LemmaTree.Nat
