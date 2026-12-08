/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0019 · Maksimum = toplam eksi minimum

`max x y = (x + y) - min x y`

Keşif motoru v1 çıktısında 71 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0019
name: LemmaTree.Nat.max_eq_add_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/

namespace LemmaTree.Nat

/-- Maksimum = toplam eksi minimum: `max x y = (x + y) - min x y` -/
theorem max_eq_add_sub_min (x y : Nat) :
    max x y = (x + y) - min x y := by
  omega

end LemmaTree.Nat
