/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0112

/-!
# LT-0118 · EBOB'da 3x + y kaydırması

`Nat.gcd x (z * Nat.gcd x y) = Nat.gcd x (z * (x + (x + (x + y))))`

Türetme motoru v2 (tur 4) LT-0068, LT-0067, LT-0112 lemmalarını 4 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0118
name: LemmaTree.Nat.gcd_mul_gcd_eq_gcd_mul_three_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-4]
---
-/

namespace LemmaTree.Nat

/-- EBOB'da 3x + y kaydırması: `Nat.gcd x (z * Nat.gcd x y) = Nat.gcd x (z * (x + (x + (x + y))))` -/
theorem gcd_mul_gcd_eq_gcd_mul_three_add (x y z : Nat) :
    Nat.gcd x (z * Nat.gcd x y) = Nat.gcd x (z * (x + (x + (x + y)))) := by
  exact ((((LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd x z y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x z y)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd x z (x + y))).trans (LemmaTree.Nat.gcd_mul_two_add_eq_gcd_mul_gcd x (x + y) z).symm

end LemmaTree.Nat
