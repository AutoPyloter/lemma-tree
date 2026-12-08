/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0008 · Toplamın maksimumunu dışarı alma

`max x (y + z) = y + max z (x - y)`

Keşif motoru v1 çıktısında 74 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0008
name: LemmaTree.Nat.max_add_eq_add_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Toplamın maksimumunu dışarı alma: `max x (y + z) = y + max z (x - y)` -/
theorem max_add_eq_add_max_sub (x y z : Nat) :
    max x (y + z) = y + max z (x - y) := by
  omega

end LemmaTree.Nat
