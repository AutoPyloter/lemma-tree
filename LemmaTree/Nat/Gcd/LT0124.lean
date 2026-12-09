/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0118
import LemmaTree.Nat.Gcd.LT0111
import LemmaTree.Nat.Gcd.LT0119

/-!
# LT-0124 · 3x + y kaydırması ile max-min EBOB'u

`Nat.gcd x (y * (x + (x + (x + y)))) = Nat.gcd (max x (y * y)) (min x (y * y))`

Türetme motoru v2 (tur 5) LT-0118, LT-0111, LT-0119 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0124
name: LemmaTree.Nat.gcd_mul_three_add_eq_gcd_max_min_sq
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- 3x + y kaydırması ile max-min EBOB'u: `Nat.gcd x (y * (x + (x + (x + y)))) = Nat.gcd (max x (y * y)) (min x (y * y))` -/
theorem gcd_mul_three_add_eq_gcd_max_min_sq (x y : Nat) :
    Nat.gcd x (y * (x + (x + (x + y)))) = Nat.gcd (max x (y * y)) (min x (y * y)) := by
  exact (((LemmaTree.Nat.gcd_mul_gcd_eq_gcd_mul_three_add x y y).symm).trans (LemmaTree.Nat.gcd_mul_add_add_eq_gcd_mul_gcd x y).symm).trans (LemmaTree.Nat.gcd_max_min_mul_eq_gcd_mul_two_add y y x).symm

end LemmaTree.Nat
