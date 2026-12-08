/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0009 · Kesik farkı toplamın içine alma

`x + (y - z) = (x + y) - min y z`

Keşif motoru v1 çıktısında 77 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0009
name: LemmaTree.Nat.add_sub_eq_add_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Kesik farkı toplamın içine alma: `x + (y - z) = (x + y) - min y z` -/
theorem add_sub_eq_add_sub_min (x y z : Nat) :
    x + (y - z) = (x + y) - min y z := by
  omega

end LemmaTree.Nat
