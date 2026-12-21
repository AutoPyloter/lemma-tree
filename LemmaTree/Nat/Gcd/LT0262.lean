/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0168
import LemmaTree.Nat.Gcd.LT0225

/-!
# LT-0262 · ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y)

`Nat.gcd x (min x y) * Nat.gcd y (min x y) = Nat.gcd x y * min x y`

LT-0225 (ebob(x, x - y) · ebob(y, y - x) = ebob(x,y) · min(x,y)) içindeki iki kesik çıkarma, LT-0168 (ebob(x, x - y) = ebob(x, min(x,y))) iki yönde uygulanarak min'e çevrilerek türetildi; iki çarpan da aynı min(x,y)'ye bakar.

---
id: LT-0262
name: LemmaTree.Nat.gcd_min_mul_gcd_min_eq_gcd_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-21
method: elle-turetim
mathlib: none
tags: [gcd, min, mul, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y): `Nat.gcd x (min x y) * Nat.gcd y (min x y) = Nat.gcd x y * min x y` -/
theorem gcd_min_mul_gcd_min_eq_gcd_mul_min (x y : Nat) :
    Nat.gcd x (min x y) * Nat.gcd y (min x y) = Nat.gcd x y * min x y := by
  have h := gcd_tsub_eq_gcd_min y x
  rw [Nat.min_comm y x] at h
  rw [← h, ← gcd_tsub_eq_gcd_min, gcd_tsub_mul_gcd_tsub_eq_gcd_mul_min]

end LemmaTree.Nat
