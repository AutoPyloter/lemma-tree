/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0021

/-!
# LT-0030 · Mutlak fark ötelemeyle değişmez

`((x + z) - (y + z)) + ((y + z) - (x + z)) = (x - y) + (y - x)`

İki taraf LT-0021 ile `max - min` biçimine getirilir.

---
id: LT-0030
name: LemmaTree.Nat.dist_add_right
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: benzer: Nat.dist_add_add_right (Nat.dist tanımıyla)
tags: [mutlak-fark, öteleme, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark ötelemeyle değişmez: `((x + z) - (y + z)) + ((y + z) - (x + z)) = (x - y) + (y - x)` -/
theorem dist_add_right (x y z : Nat) :
    ((x + z) - (y + z)) + ((y + z) - (x + z)) = (x - y) + (y - x) := by
  rw [sub_add_sub_eq_max_sub_min_self, sub_add_sub_eq_max_sub_min_self]
  omega

end LemmaTree.Nat
