/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0011 · Maksimumdan çıkarma

`x - max y z = max x y - max y z`

Keşif motoru v1 çıktısında 91 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0011
name: LemmaTree.Nat.sub_max_eq_max_sub_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Maksimumdan çıkarma: `x - max y z = max x y - max y z` -/
theorem sub_max_eq_max_sub_max (x y z : Nat) :
    x - max y z = max x y - max y z := by
  omega

end LemmaTree.Nat
