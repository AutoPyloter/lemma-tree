/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0056 · Minimumdan çıkarmada çıkanı kırpma

`min x y - z = min x y - min x z`

Günlük keşif 2026-12-09-gece8, aday 6. Mathlib taraması: yok.

---
id: LT-0056
name: LemmaTree.Nat.min_sub_eq_min_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Minimumdan çıkarmada çıkanı kırpma: `min x y - z = min x y - min x z` -/
theorem min_sub_eq_min_sub_min (x y z : Nat) :
    min x y - z = min x y - min x z := by
  omega

end LemmaTree.Nat
