/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0262
import LemmaTree.Nat.Gcd.LT0269

/-!
# LT-0270 · ebob(min(x,y), x mod y) · ebob(min(x,y), y mod x) = ebob(x,y) · min(x,y)

`Nat.gcd (min x y) (x % y) * Nat.gcd (min x y) (y % x) = Nat.gcd x y * min x y`

LT-0269 (ebob(x, min(x,y)) = ebob(min(x,y), x mod y)) iki yönde uygulanıp LT-0262 (ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y)) ile birleştirilerek türetildi: iki yöndeki Öklid adımının çarpımı.

---
id: LT-0270
name: LemmaTree.Nat.gcd_min_mod_mul_gcd_min_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-28
method: elle-turetim
mathlib: none
tags: [gcd, min, mod, turetim]
---
-/

namespace LemmaTree.Nat

/-- ebob(min(x,y), x mod y) · ebob(min(x,y), y mod x) = ebob(x,y) · min(x,y): `Nat.gcd (min x y) (x % y) * Nat.gcd (min x y) (y % x) = Nat.gcd x y * min x y` -/
theorem gcd_min_mod_mul_gcd_min_mod (x y : Nat) :
    Nat.gcd (min x y) (x % y) * Nat.gcd (min x y) (y % x) = Nat.gcd x y * min x y := by
  have h := gcd_min_eq_gcd_min_mod y x
  rw [Nat.min_comm y x] at h
  rw [← gcd_min_eq_gcd_min_mod x y, ← h, gcd_min_mul_gcd_min_eq_gcd_mul_min]

end LemmaTree.Nat
