/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0097 · x ile z arasında gizli simetri (EBOB'lu)

`min x (Nat.gcd y z - y) = min z (Nat.gcd x y - y)`

Günlük keşif 2026-12-09-gece10, aday 2. Mathlib taraması: yok.

---
id: LT-0097
name: LemmaTree.Nat.min_gcd_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, min, tsub, simetri]
---
-/

namespace LemmaTree.Nat

/-- x ile z arasında gizli simetri (EBOB'lu): `min x (Nat.gcd y z - y) = min z (Nat.gcd x y - y)` -/
theorem min_gcd_sub_symm (x y z : Nat) :
    min x (Nat.gcd y z - y) = min z (Nat.gcd x y - y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
