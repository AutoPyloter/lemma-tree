/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0022

/-!
# LT-0032 · İki yönlü farkların maksimumu artı minimum = maksimum

`max (x - y) (y - x) + min x y = max x y`

LT-0022 üzerine kurulu (3. nesil).

---
id: LT-0032
name: LemmaTree.Nat.max_sub_sub_add_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mutlak-fark, max, min, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- İki yönlü farkların maksimumu artı minimum = maksimum: `max (x - y) (y - x) + min x y = max x y` -/
theorem max_sub_sub_add_min (x y : Nat) :
    max (x - y) (y - x) + min x y = max x y := by
  rw [max_sub_sub_eq_max_sub_min]
  omega

end LemmaTree.Nat
