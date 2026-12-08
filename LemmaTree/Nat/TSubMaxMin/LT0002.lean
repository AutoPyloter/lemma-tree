/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0002 · Kesik fark artı maksimum

`(x - y) + max y z = max x y + (z - y)`

Keşif motoru v1 çıktısında 118 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0002
name: LemmaTree.Nat.sub_add_max_eq_max_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max]
---
-/

namespace LemmaTree.Nat

/-- Kesik fark artı maksimum: `(x - y) + max y z = max x y + (z - y)` -/
theorem sub_add_max_eq_max_add_sub (x y z : Nat) :
    (x - y) + max y z = max x y + (z - y) := by
  omega

end LemmaTree.Nat
