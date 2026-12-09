/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0092
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0112

/-!
# LT-0120 · Toplam ve min'in EBOB'u, çarpım kaydırmasıyla

`Nat.gcd (z + x * y) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))`

Türetme motoru v2 (tur 4) LT-0092, LT-0068, LT-0112 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0120
name: LemmaTree.Nat.gcd_add_mul_min_eq_gcd_mul_two_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Toplam ve min'in EBOB'u, çarpım kaydırmasıyla: `Nat.gcd (z + x * y) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))` -/
theorem gcd_add_mul_min_eq_gcd_mul_two_add (x y z : Nat) :
    Nat.gcd (z + x * y) (min z (x * y)) = Nat.gcd z (x * (z + (z + y))) := by
  exact (((LemmaTree.Nat.gcd_eq_gcd_add_min z (x * y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd z x y)).trans (LemmaTree.Nat.gcd_mul_two_add_eq_gcd_mul_gcd z y x).symm

end LemmaTree.Nat
