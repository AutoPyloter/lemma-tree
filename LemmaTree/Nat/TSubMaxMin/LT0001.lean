/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0001 · Ardışık kesik farkların toplamı

`(x - y) + (y - z) = max x y - min y z`

Keşif motoru v1 çıktısında 117 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0001
name: LemmaTree.Nat.sub_add_sub_eq_max_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Ardışık kesik farkların toplamı: `(x - y) + (y - z) = max x y - min y z` -/
theorem sub_add_sub_eq_max_sub_min (x y z : Nat) :
    (x - y) + (y - z) = max x y - min y z := by
  omega

end LemmaTree.Nat
