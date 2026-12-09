/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0072
import LemmaTree.Nat.Dist.LT0031

/-!
# LT-0073 · Ötelenmiş EBOB biçimli mutlak fark büyük sayıyı aşamaz

`Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) ≤ max x y`

4. nesil: LT-0072 → LT-0063 → mutlak fark, LT-0031 ile sınırlanır.

---
id: LT-0073
name: LemmaTree.Nat.gcd_sub_sub_add_right_le_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [gcd, mutlak-fark, eşitsizlik, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Ötelenmiş EBOB biçimli mutlak fark büyük sayıyı aşamaz: `Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) ≤ max x y` -/
theorem gcd_sub_sub_add_right_le_max (x y z : Nat) :
    Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) ≤ max x y := by
  rw [gcd_sub_sub_add_right, ← sub_add_sub_eq_gcd_sub_sub]
  exact dist_le_max x y

end LemmaTree.Nat
