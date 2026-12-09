/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0054 · Maksimumu aşan kısmı ekleme

`x + (y - max x z) = max x (y - (z - x))`

Günlük keşif 2026-12-09-gece7, aday 3. Mathlib taraması: yok.

---
id: LT-0054
name: LemmaTree.Nat.add_sub_max_eq_max_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Maksimumu aşan kısmı ekleme: `x + (y - max x z) = max x (y - (z - x))` -/
theorem add_sub_max_eq_max_sub_sub (x y z : Nat) :
    x + (y - max x z) = max x (y - (z - x)) := by
  omega

end LemmaTree.Nat
