/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0005 · Kesik farkın minimumu

`min x (y - z) = y - max z (y - x)`

Keşif motoru v1 çıktısında 85 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0005
name: LemmaTree.Nat.min_sub_eq_sub_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Kesik farkın minimumu: `min x (y - z) = y - max z (y - x)` -/
theorem min_sub_eq_sub_max_sub (x y z : Nat) :
    min x (y - z) = y - max z (y - x) := by
  omega

end LemmaTree.Nat
