/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0065
import LemmaTree.Nat.Lcm.LT0126

/-!
# LT-0139 · Çarpım ile EKOK, min'e karşı aynı EBOB'u verir

`Nat.gcd (x * y) (min x y) = Nat.gcd (min x y) (Nat.lcm x y)`

Türetme motoru (tur 6) LT-0065 ve LT-0126'yı zincirledi. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0139
name: LemmaTree.Nat.gcd_mul_min_eq_gcd_min_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, ekok]
---
-/

namespace LemmaTree.Nat

/-- Çarpım ile EKOK, min'e karşı aynı EBOB'u verir: `Nat.gcd (x * y) (min x y) = Nat.gcd (min x y) (Nat.lcm x y)` -/
theorem gcd_mul_min_eq_gcd_min_lcm (x y : Nat) :
    Nat.gcd (x * y) (min x y) = Nat.gcd (min x y) (Nat.lcm x y) := by
  exact ((LemmaTree.Nat.min_eq_gcd_mul_min x y).symm).trans (LemmaTree.Nat.min_eq_gcd_min_lcm x y)

end LemmaTree.Nat
