/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0019
import LemmaTree.Nat.Gcd.LT0080
import LemmaTree.Nat.Gcd.LT0067

/-!
# LT-0114 · Toplam eksi min, bir EBOB olarak

`(x + y) - min x y = Nat.gcd (max x y) (x * (max x y + y))`

Türetme motoru v2 LT-0019, LT-0080, LT-0067 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0114
name: LemmaTree.Nat.add_tsub_min_eq_gcd_max_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Toplam eksi min, bir EBOB olarak: `(x + y) - min x y = Nat.gcd (max x y) (x * (max x y + y))` -/
theorem add_tsub_min_eq_gcd_max_mul (x y : Nat) :
    (x + y) - min x y = Nat.gcd (max x y) (x * (max x y + y)) := by
  exact (((LemmaTree.Nat.max_eq_add_sub_min x y).symm).trans (LemmaTree.Nat.max_eq_gcd_max_mul x y)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (max x y) x y)

end LemmaTree.Nat
