/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Totient.LT0150
import LemmaTree.Nat.Totient.LT0151

/-!
# LT-0159 · min(φx, φ(xy)) = φ(x)·min y 1

`min (Nat.totient x) (Nat.totient (x * y)) = Nat.totient x * min y 1`

Türetme motoru (tur 7) LT-0150 ve LT-0151'i zincirledi. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0159
name: LemmaTree.Nat.min_totient_mul_eq_mul_min_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, totient]
---
-/

namespace LemmaTree.Nat

/-- min(φx, φ(xy)) = φ(x)·min y 1: `min (Nat.totient x) (Nat.totient (x * y)) = Nat.totient x * min y 1` -/
theorem min_totient_mul_eq_mul_min_one (x y : Nat) :
    min (Nat.totient x) (Nat.totient (x * y)) = Nat.totient x * min y 1 := by
  exact ((LemmaTree.Nat.totient_min_mul_eq_min_totient x y).symm).trans (LemmaTree.Nat.totient_min_mul_eq_mul_min_one x y)

end LemmaTree.Nat
