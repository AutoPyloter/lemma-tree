/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0211 · Toplama ile kesik farkın max ile yazılışı

`x + (y - z) = max x ((x + y) - z)`

Günlük keşif 2026-12-09-2, aday 2. Mathlib taraması: yok.

`add_tsub_assoc_of_le`'nin koşulsuz bir biçimi: `z ≤ y` ise iki yan `x + y - z`, değilse `x`.

---
id: LT-0211
name: LemmaTree.Nat.add_sub_eq_max_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, add]
---
-/

namespace LemmaTree.Nat

/-- Toplama ile kesik farkın max ile yazılışı: `x + (y - z) = max x ((x + y) - z)` -/
theorem add_sub_eq_max_add_sub (x y z : Nat) :
    x + (y - z) = max x ((x + y) - z) := by
  omega

end LemmaTree.Nat
