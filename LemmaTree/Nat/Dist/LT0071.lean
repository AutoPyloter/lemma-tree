/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Dist.LT0029

/-!
# LT-0071 · Mutlak farkı sıfır olan sayılar her noktaya eşit uzaklıktadır

`(x - y) + (y - x) = 0 → (x - z) + (z - x) = (y - z) + (z - y)`

LT-0029 üzerine kurulu: mutlak fark sıfırsa x = y, gerisi yerine koyma.

---
id: LT-0071
name: LemmaTree.Nat.dist_congr_of_dist_eq_zero
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Mutlak farkı sıfır olan sayılar her noktaya eşit uzaklıktadır: `(x - y) + (y - x) = 0 → (x - z) + (z - x) = (y - z) + (z - y)` -/
theorem dist_congr_of_dist_eq_zero (x y z : Nat) :
    (x - y) + (y - x) = 0 → (x - z) + (z - x) = (y - z) + (z - y) := by
  intro h
  rw [(dist_eq_zero_iff x y).mp h]

end LemmaTree.Nat
