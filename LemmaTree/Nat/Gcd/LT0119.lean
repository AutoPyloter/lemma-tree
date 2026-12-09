/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0064
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0112

/-!
# LT-0119 · Max ve min'in EBOB'u, çarpım kaydırmasıyla

`Nat.gcd (max z (x * y)) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))`

Türetme motoru v2 (tur 4) LT-0064, LT-0068, LT-0112 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0119
name: LemmaTree.Nat.gcd_max_min_mul_eq_gcd_mul_two_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Max ve min'in EBOB'u, çarpım kaydırmasıyla: `Nat.gcd (max z (x * y)) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))` -/
theorem gcd_max_min_mul_eq_gcd_mul_two_add (x y z : Nat) :
    Nat.gcd (max z (x * y)) (min z (x * y)) = Nat.gcd z (x * (z + (z + y))) := by
  exact (((LemmaTree.Nat.gcd_eq_gcd_max_min z (x * y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd z x y)).trans (LemmaTree.Nat.gcd_mul_two_add_eq_gcd_mul_gcd z y x).symm

end LemmaTree.Nat
