/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0082
import LemmaTree.Nat.TSubMaxMin.LT0053

/-!
# LT-0086 · İki gizli simetrinin buluşması

`x + (y - min x z) = max y (x + (y - z))`

LT-0082 ile LT-0053 aynı ifadeyi (max x (y + (x − z))) iki farklı biçimde yazar; bu lemma ikisini bağlar.

---
id: LT-0086
name: LemmaTree.Nat.add_sub_min_eq_max_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- İki gizli simetrinin buluşması: `x + (y - min x z) = max y (x + (y - z))` -/
theorem add_sub_min_eq_max_add_sub (x y z : Nat) :
    x + (y - min x z) = max y (x + (y - z)) := by
  rw [← max_add_sub_eq_add_sub_min, max_add_sub_symm]

end LemmaTree.Nat
