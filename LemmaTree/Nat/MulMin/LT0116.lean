/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.MulMaxMin.LT0049
import LemmaTree.Nat.MulMin.LT0024

/-!
# LT-0116 · Min içinde çarpımı min ile değiştirme

`min x (x * y * max x y) = min x (min x y * max x y)`

Türetme motoru v2 LT-0049, LT-0024 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0116
name: LemmaTree.Nat.min_mul_mul_max_eq_min_min_mul_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Min içinde çarpımı min ile değiştirme: `min x (x * y * max x y) = min x (min x y * max x y)` -/
theorem min_mul_mul_max_eq_min_min_mul_max (x y : Nat) :
    min x (x * y * max x y) = min x (min x y * max x y) := by
  exact (((LemmaTree.Nat.min_mul_eq_min_mul_max x (x * y) y).symm).trans (LemmaTree.Nat.min_mul_min_eq_min_mul_mul x x y).symm).trans (LemmaTree.Nat.min_mul_eq_min_mul_max x (min x y) y)

end LemmaTree.Nat
