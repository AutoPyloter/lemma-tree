/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.MulMax.LT0036
import LemmaTree.Nat.MulMax.LT0077

/-!
# LT-0088 · Toplamlı çarpımın maksimumu, kapalı biçim

`max x (y + x * y) = y + x * max y 1`

LT-0036 (toplananı dışarı alma) ve LT-0077 (max(x, xy) = x·max(y,1)) art arda uygulanır.

---
id: LT-0088
name: LemmaTree.Nat.max_add_mul_eq_add_mul_max_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mul, max, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Toplamlı çarpımın maksimumu, kapalı biçim: `max x (y + x * y) = y + x * max y 1` -/
theorem max_add_mul_eq_add_mul_max_one (x y : Nat) :
    max x (y + x * y) = y + x * max y 1 := by
  rw [max_add_mul_eq_add_max_mul, max_mul_eq_mul_max_one]

end LemmaTree.Nat
