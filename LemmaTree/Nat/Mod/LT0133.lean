/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0133 · Kendinden büyük bölenle kalan

`x % (x + y) = x % max 1 (x + y)`

Günlük keşif 2026-12-09-genis-mod, aday 19. Mathlib taraması: bulunamadı.

---
id: LT-0133
name: LemmaTree.Nat.mod_add_eq_mod_max_one_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mod, max]
---
-/

namespace LemmaTree.Nat

/-- Kendinden büyük bölenle kalan: `x % (x + y) = x % max 1 (x + y)` -/
theorem mod_add_eq_mod_max_one_add (x y : Nat) :
    x % (x + y) = x % max 1 (x + y) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
