/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0091 · Bir'den büyük kısmı ayırma

`max 1 (x + min x y) = min x y + max x 1`

Günlük keşif 2026-12-09-gece19, aday 1. Mathlib taraması: yok.

---
id: LT-0091
name: LemmaTree.Nat.max_one_add_min_eq_min_add_max_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [max, min]
---
-/

namespace LemmaTree.Nat

/-- Bir'den büyük kısmı ayırma: `max 1 (x + min x y) = min x y + max x 1` -/
theorem max_one_add_min_eq_min_add_max_one (x y : Nat) :
    max 1 (x + min x y) = min x y + max x 1 := by
  omega

end LemmaTree.Nat
