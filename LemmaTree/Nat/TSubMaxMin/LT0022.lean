/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0018
import LemmaTree.Nat.TSubMaxMin.LT0021

/-!
# LT-0022 · İki yönlü farkların maksimumu

`max (x - y) (y - x) = max x y - min x y`

Diğer lemmalar birleştirilerek türetildi.

---
id: LT-0022
name: LemmaTree.Nat.max_sub_sub_eq_max_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- İki yönlü farkların maksimumu: `max (x - y) (y - x) = max x y - min x y` -/
theorem max_sub_sub_eq_max_sub_min (x y : Nat) :
    max (x - y) (y - x) = max x y - min x y := by
  rw [← sub_add_sub_eq_max_sub_sub, sub_add_sub_eq_max_sub_min_self]

end LemmaTree.Nat
