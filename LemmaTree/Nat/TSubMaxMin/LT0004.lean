/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0004 · y ile z'nin yer değiştirmesi altında değişmezlik

`min x y - (x - z) = min x z - (x - y)`

Keşif motoru v1 çıktısında 120 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0004
name: LemmaTree.Nat.min_sub_sub_swap
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min, simetri]
---
-/

namespace LemmaTree.Nat

/-- y ile z'nin yer değiştirmesi altında değişmezlik: `min x y - (x - z) = min x z - (x - y)` -/
theorem min_sub_sub_swap (x y z : Nat) :
    min x y - (x - z) = min x z - (x - y) := by
  omega

end LemmaTree.Nat
