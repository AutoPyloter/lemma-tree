/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0051

/-!
# LT-0215 · Üç katlı kesik farkın min biçimi

`min x (y - (z - x)) = x - (max x z - y)`

LT-0051'den türetildi (`x - (y - (z - x)) = min x (max x z - y)`): iki yana `x - ·` uygulanır; `Nat.sub_sub_eq_min` ve `Nat.sub_sub_self` ile sadeleşir. Keşif motoru aynı ifadeyi 2026-12-09-gece6 oturumunda (aday 3) aday olarak bulmuştu.

---
id: LT-0215
name: LemmaTree.Nat.min_sub_sub_eq_sub_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: elle-turetim
mathlib: none
tags: [tsub, max, min, turetim]
---
-/

namespace LemmaTree.Nat

/-- Üç katlı kesik farkın min biçimi: `min x (y - (z - x)) = x - (max x z - y)` -/
theorem min_sub_sub_eq_sub_max_sub (x y z : Nat) :
    min x (y - (z - x)) = x - (max x z - y) := by
  rw [← Nat.sub_sub_eq_min, sub_sub_sub_eq_min_max_sub x y z, ← Nat.sub_sub_eq_min,
    Nat.sub_sub_self (Nat.sub_le _ _)]

end LemmaTree.Nat
