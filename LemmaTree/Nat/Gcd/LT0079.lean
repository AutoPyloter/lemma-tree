/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0079 · EBOB içine maksimumu gömme

`Nat.gcd x y = Nat.gcd x (Nat.gcd y (max x y))`

Günlük keşif 2026-12-09-gece9, aday 12. Mathlib taraması: yok.

---
id: LT-0079
name: LemmaTree.Nat.gcd_eq_gcd_gcd_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [gcd, max]
---
-/

namespace LemmaTree.Nat

/-- EBOB içine maksimumu gömme: `Nat.gcd x y = Nat.gcd x (Nat.gcd y (max x y))` -/
theorem gcd_eq_gcd_gcd_max (x y : Nat) :
    Nat.gcd x y = Nat.gcd x (Nat.gcd y (max x y)) := by
  grind

end LemmaTree.Nat
