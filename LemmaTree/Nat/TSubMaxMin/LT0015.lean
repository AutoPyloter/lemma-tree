/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0015 · Alttan kıstırma

`min x (max y (x - z)) = x - min z (x - y)`

Keşif motoru v1 çıktısında 111 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0015
name: LemmaTree.Nat.min_max_sub_eq_sub_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Alttan kıstırma: `min x (max y (x - z)) = x - min z (x - y)` -/
theorem min_max_sub_eq_sub_min_sub (x y z : Nat) :
    min x (max y (x - z)) = x - min z (x - y) := by
  omega

end LemmaTree.Nat
