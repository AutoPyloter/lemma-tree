/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0108
import LemmaTree.Nat.Gcd.LT0062

/-!
# LT-0113 · Toplamla EBOB'da çapraz simetri

`Nat.gcd (x + y) (x * Nat.gcd (x + y) y) = Nat.gcd (x + y) (y * Nat.gcd (x + y) x)`

Türetme motoru v2 LT-0068, LT-0108, LT-0062 lemmalarını 4 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0113
name: LemmaTree.Nat.gcd_add_mul_gcd_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-4]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da çapraz simetri: `Nat.gcd (x + y) (x * Nat.gcd (x + y) y) = Nat.gcd (x + y) (y * Nat.gcd (x + y) x)` -/
theorem gcd_add_mul_gcd_symm (x y : Nat) :
    Nat.gcd (x + y) (x * Nat.gcd (x + y) y) = Nat.gcd (x + y) (y * Nat.gcd (x + y) x) := by
  exact ((((LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) x y).symm).trans (LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul x y).symm).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y x)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) y x)

end LemmaTree.Nat
