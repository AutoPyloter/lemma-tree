/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0151 · φ(min x xy) = φ(x)·min y 1

`Nat.totient (min x (x * y)) = Nat.totient x * min y 1`

Günlük keşif 2026-12-09-phi-e, aday 5 (Lean otomatik kanıtladı). Mathlib taraması: bulunamadı.

---
id: LT-0151
name: LemmaTree.Nat.totient_min_mul_eq_mul_min_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(min x xy) = φ(x)·min y 1: `Nat.totient (min x (x * y)) = Nat.totient x * min y 1` -/
theorem totient_min_mul_eq_mul_min_one (x y : Nat) :
    Nat.totient (min x (x * y)) = Nat.totient x * min y 1 := by
  (rcases Nat.eq_zero_or_pos x with rfl | hx <;> rcases Nat.eq_zero_or_pos y with rfl | hy <;> simp_all [min_def, max_def] <;> (try split_ifs) <;> (first | omega | nlinarith [Nat.mul_le_mul_left x (Nat.zero_le x), Nat.mul_le_mul_left x (Nat.zero_le y), Nat.mul_le_mul_left y (Nat.zero_le x), Nat.mul_le_mul_left y (Nat.zero_le y)]))

end LemmaTree.Nat
