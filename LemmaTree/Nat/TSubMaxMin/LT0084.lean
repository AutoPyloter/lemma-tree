/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0084 · Toplam pozitif ⇔ en büyük pozitif

`min 1 (x + (y + z)) = min 1 (max x (y + z))`

Günlük keşif 2026-12-09-gece13, aday 3. Mathlib taraması: yok.

---
id: LT-0084
name: LemmaTree.Nat.min_one_add_add_eq_min_one_max_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [max, min, pozitiflik]
---
-/

namespace LemmaTree.Nat

/-- Toplam pozitif ⇔ en büyük pozitif: `min 1 (x + (y + z)) = min 1 (max x (y + z))` -/
theorem min_one_add_add_eq_min_one_max_max (x y z : Nat) :
    min 1 (x + (y + z)) = min 1 (max x (y + z)) := by
  omega

end LemmaTree.Nat
