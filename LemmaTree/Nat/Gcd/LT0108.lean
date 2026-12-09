/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0070
import LemmaTree.Nat.Gcd.LT0062

/-!
# LT-0108 · EBOB'de kare yerine çarpım

`Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (x * y)`

Türetme motoru (scripts/turet.py) LT-0070 ve LT-0062 lemmalarını zincirleyerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0108
name: LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme]
---
-/

namespace LemmaTree.Nat

/-- EBOB'de kare yerine çarpım: `Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (x * y)` -/
theorem gcd_add_mul_self_eq_gcd_add_mul (x y : Nat) :
    Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (x * y) := by
  exact (LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul_self x y).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y y).symm

end LemmaTree.Nat
