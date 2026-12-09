/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0090 · Bir ile kırpılmış maksimum

`max x (min y 1) = min (x + y) (max x 1)`

Günlük keşif 2026-12-09-gece19, aday 2. Mathlib taraması: yok.

---
id: LT-0090
name: LemmaTree.Nat.max_min_one_eq_min_add_max_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [max, min, pozitiflik]
---
-/

namespace LemmaTree.Nat

/-- Bir ile kırpılmış maksimum: `max x (min y 1) = min (x + y) (max x 1)` -/
theorem max_min_one_eq_min_add_max_one (x y : Nat) :
    max x (min y 1) = min (x + y) (max x 1) := by
  omega

end LemmaTree.Nat
