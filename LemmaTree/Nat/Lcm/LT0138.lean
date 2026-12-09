/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Lcm.LT0126
import LemmaTree.Nat.Lcm.LT0127

/-!
# LT-0138 · Min ile EBOB/EKOK yer değiştirmesi

`Nat.gcd (min x y) (Nat.lcm x y) = Nat.lcm (min x y) (Nat.gcd x y)`

Türetme motoru (tur 6) LT-0126 ve LT-0127'yi zincirledi. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0138
name: LemmaTree.Nat.gcd_min_lcm_eq_lcm_min_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, ekok]
---
-/

namespace LemmaTree.Nat

/-- Min ile EBOB/EKOK yer değiştirmesi: `Nat.gcd (min x y) (Nat.lcm x y) = Nat.lcm (min x y) (Nat.gcd x y)` -/
theorem gcd_min_lcm_eq_lcm_min_gcd (x y : Nat) :
    Nat.gcd (min x y) (Nat.lcm x y) = Nat.lcm (min x y) (Nat.gcd x y) := by
  exact ((LemmaTree.Nat.min_eq_gcd_min_lcm x y).symm).trans (LemmaTree.Nat.min_eq_lcm_min_gcd x y)

end LemmaTree.Nat
