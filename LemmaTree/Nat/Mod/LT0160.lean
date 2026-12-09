/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Mod.LT0136
import LemmaTree.Nat.Mod.LT0137

/-!
# LT-0160 · min(x², y mod x) = min(x,1)·(y mod x)

`min (x * x) (y % x) = min x 1 * (y % x)`

Türetme motoru (tur 7) LT-0136 ve LT-0137'yi zincirledi. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0160
name: LemmaTree.Nat.min_sq_mod_eq_min_one_mul_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, mod]
---
-/

namespace LemmaTree.Nat

/-- min(x², y mod x) = min(x,1)·(y mod x): `min (x * x) (y % x) = min x 1 * (y % x)` -/
theorem min_sq_mod_eq_min_one_mul_mod (x y : Nat) :
    min (x * x) (y % x) = min x 1 * (y % x) := by
  exact ((LemmaTree.Nat.min_mod_eq_min_mul_self_mod x y).symm).trans (LemmaTree.Nat.min_mod_eq_min_one_mul_mod x y)

end LemmaTree.Nat
