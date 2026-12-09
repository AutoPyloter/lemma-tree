/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0063
import LemmaTree.Nat.Dist.LT0030

/-!
# LT-0072 · EBOB biçimli mutlak fark ötelemeyle değişmez

`Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) = Nat.gcd (x - y) (y - x)`

İki ailenin buluşması: LT-0063 (mutlak fark = EBOB) ile LT-0030 (mutlak fark ötelemeyle değişmez) birleşir.

---
id: LT-0072
name: LemmaTree.Nat.gcd_sub_sub_add_right
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [gcd, tsub, mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- EBOB biçimli mutlak fark ötelemeyle değişmez: `Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) = Nat.gcd (x - y) (y - x)` -/
theorem gcd_sub_sub_add_right (x y z : Nat) :
    Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) = Nat.gcd (x - y) (y - x) := by
  rw [← sub_add_sub_eq_gcd_sub_sub, ← sub_add_sub_eq_gcd_sub_sub, dist_add_right]

end LemmaTree.Nat
