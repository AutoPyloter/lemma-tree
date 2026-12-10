/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0213

/-!
# LT-0214 · Kesik farkla kırpılmış minimum

`min x (y - z) = x - ((x + z) - y)`

LT-0213'ten türetildi: iki yana `x - ·` uygulanır; `Nat.sub_sub_eq_min` (a - (a - b) = min a b) ve `Nat.sub_sub_self` ile sadeleşir. Keşif motoru aynı ifadeyi 2026-12-09-gece11 oturumunda (aday 7) aday olarak bulmuştu.

---
id: LT-0214
name: LemmaTree.Nat.min_sub_eq_sub_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: elle-turetim
mathlib: none
tags: [tsub, min, turetim]
---
-/

namespace LemmaTree.Nat

/-- Kesik farkla kırpılmış minimum: `min x (y - z) = x - ((x + z) - y)` -/
theorem min_sub_eq_sub_add_sub (x y z : Nat) :
    min x (y - z) = x - ((x + z) - y) := by
  rw [← Nat.sub_sub_eq_min, sub_sub_eq_min_add_sub x y z, ← Nat.sub_sub_eq_min,
    Nat.sub_sub_self (Nat.sub_le _ _)]

end LemmaTree.Nat
