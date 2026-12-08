/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0020 · İki yönlü kesik farktan biri sıfırdır

`min (x - y) (y - x) = 0`

Keşif motoru v1 çıktısında 53 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0020
name: LemmaTree.Nat.min_sub_sub_eq_zero
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min, mutlak-fark]
---
-/

namespace LemmaTree.Nat

/-- İki yönlü kesik farktan biri sıfırdır: `min (x - y) (y - x) = 0` -/
theorem min_sub_sub_eq_zero (x y : Nat) :
    min (x - y) (y - x) = 0 := by
  omega

end LemmaTree.Nat
