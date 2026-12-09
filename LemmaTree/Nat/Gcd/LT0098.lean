/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0098 · Öklid adımı: gcd(x, x−y) = gcd(x−y, min(x,y))

`Nat.gcd x (x - y) = Nat.gcd (x - y) (min x y)`

Günlük keşif 2026-12-09-gece10, aday 9. Mathlib taraması: yok.

---
id: LT-0098
name: LemmaTree.Nat.gcd_sub_eq_gcd_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Öklid adımı: gcd(x, x−y) = gcd(x−y, min(x,y)): `Nat.gcd x (x - y) = Nat.gcd (x - y) (min x y)` -/
theorem gcd_sub_eq_gcd_sub_min (x y : Nat) :
    Nat.gcd x (x - y) = Nat.gcd (x - y) (min x y) := by
  (simp only [min_def, max_def]; split_ifs <;> (first | omega | nlinarith))

end LemmaTree.Nat
