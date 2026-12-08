/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0001

/-!
# LT-0021 · Mutlak fark = maksimum eksi minimum

`(x - y) + (y - x) = max x y - min x y`

Diğer lemmalar birleştirilerek türetildi.

---
id: LT-0021
name: LemmaTree.Nat.sub_add_sub_eq_max_sub_min_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: benzer: Nat.dist_eq_max_sub_min (Nat.dist tanımıyla)
tags: [tsub, max, min, mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark = maksimum eksi minimum: `(x - y) + (y - x) = max x y - min x y` -/
theorem sub_add_sub_eq_max_sub_min_self (x y : Nat) :
    (x - y) + (y - x) = max x y - min x y := by
  have h := sub_add_sub_eq_max_sub_min x y x
  rwa [Nat.min_comm y x] at h

end LemmaTree.Nat
