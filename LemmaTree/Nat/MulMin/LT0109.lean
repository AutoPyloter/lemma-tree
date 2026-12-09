/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.MulMin.LT0027
import LemmaTree.Nat.TSubMaxMin.LT0056

/-!
# LT-0109 · Fark ile çarpımın minimumu

`min (x - y) (x * y) = min x (x * y) - min x y`

Türetme motoru (scripts/turet.py) LT-0027 ve LT-0056 lemmalarını zincirleyerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0109
name: LemmaTree.Nat.min_tsub_mul_eq_min_mul_tsub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme]
---
-/

namespace LemmaTree.Nat

/-- Fark ile çarpımın minimumu: `min (x - y) (x * y) = min x (x * y) - min x y` -/
theorem min_tsub_mul_eq_min_mul_tsub_min (x y : Nat) :
    min (x - y) (x * y) = min x (x * y) - min x y := by
  exact (LemmaTree.Nat.min_sub_mul_eq_min_mul_sub x y y).trans (LemmaTree.Nat.min_sub_eq_min_sub_min x (x * y) y)

end LemmaTree.Nat
