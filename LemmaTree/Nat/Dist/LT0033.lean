/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Dist.LT0028

/-!
# LT-0033 · Dört nokta için üçgen eşitsizliği

`(x - w) + (w - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) + ((z - w) + (w - z))`

LT-0028 (üçgen eşitsizliği) iki kez uygulanarak elde edilir; ağacın 3. nesli.

---
id: LT-0033
name: LemmaTree.Nat.dist_triangle_four
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [mutlak-fark, eşitsizlik, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Dört nokta için üçgen eşitsizliği: `(x - w) + (w - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) + ((z - w) + (w - z))` -/
theorem dist_triangle_four (x y z w : Nat) :
    (x - w) + (w - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) + ((z - w) + (w - z)) := by
  have h₁ := dist_triangle x z w
  have h₂ := dist_triangle x y z
  omega

end LemmaTree.Nat
