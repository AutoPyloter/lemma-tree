/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0050 · Alttan kıstırmada sıra değişimi

`min x (max y (x - z)) = max (min x y) (x - z)`

Günlük keşif 2026-12-09-gece6, aday 1. Mathlib taraması: yok.

---
id: LT-0050
name: LemmaTree.Nat.min_max_sub_eq_max_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Alttan kıstırmada sıra değişimi: `min x (max y (x - z)) = max (min x y) (x - z)` -/
theorem min_max_sub_eq_max_min_sub (x y z : Nat) :
    min x (max y (x - z)) = max (min x y) (x - z) := by
  omega

end LemmaTree.Nat
