/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0021

/-!
# LT-0029 · Mutlak fark sıfırsa sayılar eşittir

`(x - y) + (y - x) = 0 ↔ x = y`

LT-0021'in doğrudan sonucu.

---
id: LT-0029
name: LemmaTree.Nat.dist_eq_zero_iff
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: benzer: Nat.eq_of_dist_eq_zero + Nat.dist_eq_zero (Nat.dist tanımıyla)
tags: [mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark sıfırsa sayılar eşittir: `(x - y) + (y - x) = 0 ↔ x = y` -/
theorem dist_eq_zero_iff (x y : Nat) :
    (x - y) + (y - x) = 0 ↔ x = y := by
  rw [sub_add_sub_eq_max_sub_min_self]
  omega

end LemmaTree.Nat
