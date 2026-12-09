/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0119

/-!
# LT-0125 · İç EBOB ile max-min EBOB'u

`Nat.gcd x (y * Nat.gcd x (x + y)) = Nat.gcd (max x (y * y)) (min x (y * y))`

Türetme motoru v2 (tur 5) LT-0068, LT-0067, LT-0119 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0125
name: LemmaTree.Nat.gcd_mul_gcd_add_eq_gcd_max_min_sq
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- İç EBOB ile max-min EBOB'u: `Nat.gcd x (y * Nat.gcd x (x + y)) = Nat.gcd (max x (y * y)) (min x (y * y))` -/
theorem gcd_mul_gcd_add_eq_gcd_max_min_sq (x y : Nat) :
    Nat.gcd x (y * Nat.gcd x (x + y)) = Nat.gcd (max x (y * y)) (min x (y * y)) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd x y (x + y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x y (x + y))).trans (LemmaTree.Nat.gcd_max_min_mul_eq_gcd_mul_two_add y y x).symm

end LemmaTree.Nat
