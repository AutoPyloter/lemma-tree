/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0055 · Maksimuma fazlalığı ekleme

`max x (y + (y - x)) = max x y + (y - x)`

Günlük keşif 2026-12-09-gece7, aday 7. Mathlib taraması: yok.

---
id: LT-0055
name: LemmaTree.Nat.max_add_sub_eq_max_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Maksimuma fazlalığı ekleme: `max x (y + (y - x)) = max x y + (y - x)` -/
theorem max_add_sub_eq_max_add_sub (x y : Nat) :
    max x (y + (y - x)) = max x y + (y - x) := by
  omega

end LemmaTree.Nat
