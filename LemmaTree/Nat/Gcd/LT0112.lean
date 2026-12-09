/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0068

/-!
# LT-0112 · LT-0111'in genellemesi: çarpan serbest

`Nat.gcd x (z * (x + (x + y))) = Nat.gcd x (z * Nat.gcd x y)`

Türetme motoru v2 LT-0067, LT-0068 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0112
name: LemmaTree.Nat.gcd_mul_two_add_eq_gcd_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- LT-0111'in genellemesi: çarpan serbest: `Nat.gcd x (z * (x + (x + y))) = Nat.gcd x (z * Nat.gcd x y)` -/
theorem gcd_mul_two_add_eq_gcd_mul_gcd (x y z : Nat) :
    Nat.gcd x (z * (x + (x + y))) = Nat.gcd x (z * Nat.gcd x y) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x z (x + y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x z y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd x z y)

end LemmaTree.Nat
