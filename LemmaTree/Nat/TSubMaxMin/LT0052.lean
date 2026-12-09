/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0052 · Kırpılmış kesik farkın çözülmesi

`min x (y - (x - y)) = min x y - (x - y)`

Günlük keşif 2026-12-09-gece6, aday 5. Mathlib taraması: yok.

---
id: LT-0052
name: LemmaTree.Nat.min_sub_sub_sub_eq_min_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Kırpılmış kesik farkın çözülmesi: `min x (y - (x - y)) = min x y - (x - y)` -/
theorem min_sub_sub_sub_eq_min_sub_sub (x y : Nat) :
    min x (y - (x - y)) = min x y - (x - y) := by
  omega

end LemmaTree.Nat
