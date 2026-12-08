/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0012 · Minimumu kesik farkla yazma

`x + min y z = (x + y) - (y - z)`

Keşif motoru v1 çıktısında 95 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0012
name: LemmaTree.Nat.add_min_eq_add_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Minimumu kesik farkla yazma: `x + min y z = (x + y) - (y - z)` -/
theorem add_min_eq_add_sub_sub (x y z : Nat) :
    x + min y z = (x + y) - (y - z) := by
  omega

end LemmaTree.Nat
