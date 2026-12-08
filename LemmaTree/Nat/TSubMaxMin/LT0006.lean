/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0006 · Minimumu kaydırma

`min x (y - z) = min y (x + z) - z`

Keşif motoru v1 çıktısında 86 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0006
name: LemmaTree.Nat.min_sub_eq_min_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Minimumu kaydırma: `min x (y - z) = min y (x + z) - z` -/
theorem min_sub_eq_min_add_sub (x y z : Nat) :
    min x (y - z) = min y (x + z) - z := by
  omega

end LemmaTree.Nat
