/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0021

/-!
# LT-0028 · Mutlak fark için üçgen eşitsizliği

`(x - z) + (z - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y))`

LT-0021 ile her mutlak fark `max - min` biçimine çevrilir, gerisi doğrusal aritmetik.

---
id: LT-0028
name: LemmaTree.Nat.dist_triangle
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: benzer: Nat.dist.triangle_inequality (Nat.dist tanımıyla)
tags: [mutlak-fark, eşitsizlik, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark için üçgen eşitsizliği: `(x - z) + (z - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y))` -/
theorem dist_triangle (x y z : Nat) :
    (x - z) + (z - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) := by
  rw [sub_add_sub_eq_max_sub_min_self x z, sub_add_sub_eq_max_sub_min_self x y,
    sub_add_sub_eq_max_sub_min_self y z]
  omega

end LemmaTree.Nat
