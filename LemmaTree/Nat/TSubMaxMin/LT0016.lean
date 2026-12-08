/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0016 · x ile y arasında gizli simetri

`min x (y - (z - x)) = min y (x - (z - y))`

Keşif motoru v1 çıktısında 116 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0016
name: LemmaTree.Nat.min_sub_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- x ile y arasında gizli simetri: `min x (y - (z - x)) = min y (x - (z - y))` -/
theorem min_sub_sub_symm (x y z : Nat) :
    min x (y - (z - x)) = min y (x - (z - y)) := by
  omega

end LemmaTree.Nat
