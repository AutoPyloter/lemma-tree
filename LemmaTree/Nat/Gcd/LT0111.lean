/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0068

/-!
# LT-0111 · Üç lemmalık zincirle EBOB

`Nat.gcd x (y * (x + (x + y))) = Nat.gcd x (y * Nat.gcd x y)`

Türetme motoru v2 (scripts/turet.py --adim 4) LT-0067, LT-0067 ve LT-0068'i üç adımda zincirleyerek buldu; daha kısa bir zincir yok. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0111
name: LemmaTree.Nat.gcd_mul_add_add_eq_gcd_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Üç lemmalık zincirle EBOB: `Nat.gcd x (y * (x + (x + y))) = Nat.gcd x (y * Nat.gcd x y)` -/
theorem gcd_mul_add_add_eq_gcd_mul_gcd (x y : Nat) :
    Nat.gcd x (y * (x + (x + y))) = Nat.gcd x (y * Nat.gcd x y) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x y (x + y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add x y y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd x y y)

end LemmaTree.Nat
