/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0043

/-!
# LT-0057 · Minimum, maksimumun fazlasıyla yazılır

`min x z = z - (max x z - x)`

LT-0043'teki gizli simetride y := x alınarak elde edilir.

---
id: LT-0057
name: LemmaTree.Nat.min_eq_sub_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Minimum, maksimumun fazlasıyla yazılır: `min x z = z - (max x z - x)` -/
theorem min_eq_sub_max_sub (x z : Nat) :
    min x z = z - (max x z - x) := by
  have h := sub_max_sub_symm x x z
  rwa [Nat.max_self, Nat.sub_sub_eq_min] at h

end LemmaTree.Nat
