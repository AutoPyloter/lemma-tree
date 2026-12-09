/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0082
import LemmaTree.Nat.TSubMaxMin.LT0074

/-!
# LT-0087 · Maksimumdaki fazlalık, rolleri değiştirerek

`max x (y + (x - z)) = y + (x - min y z)`

LT-0082'nin sağ tarafı LT-0074'teki simetriyle x ↔ y rolleri değiştirilerek yazılır.

---
id: LT-0087
name: LemmaTree.Nat.max_add_sub_eq_add_sub_min_swap
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Maksimumdaki fazlalık, rolleri değiştirerek: `max x (y + (x - z)) = y + (x - min y z)` -/
theorem max_add_sub_eq_add_sub_min_swap (x y z : Nat) :
    max x (y + (x - z)) = y + (x - min y z) := by
  rw [max_add_sub_eq_add_sub_min, add_sub_min_symm]

end LemmaTree.Nat
