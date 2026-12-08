/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0018 · Mutlak fark: toplam = maksimum

`(x - y) + (y - x) = max (x - y) (y - x)`

Keşif motoru v1 çıktısında 130 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0018
name: LemmaTree.Nat.sub_add_sub_eq_max_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, mutlak-fark]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark: toplam = maksimum: `(x - y) + (y - x) = max (x - y) (y - x)` -/
theorem sub_add_sub_eq_max_sub_sub (x y : Nat) :
    (x - y) + (y - x) = max (x - y) (y - x) := by
  omega

end LemmaTree.Nat
