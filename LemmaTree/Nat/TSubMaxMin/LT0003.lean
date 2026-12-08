/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0003 · Kesik fark artı minimum

`(x - y) + min y z = max x y - (y - z)`

Keşif motoru v1 çıktısında 119 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0003
name: LemmaTree.Nat.sub_add_min_eq_max_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Kesik fark artı minimum: `(x - y) + min y z = max x y - (y - z)` -/
theorem sub_add_min_eq_max_sub_sub (x y z : Nat) :
    (x - y) + min y z = max x y - (y - z) := by
  omega

end LemmaTree.Nat
