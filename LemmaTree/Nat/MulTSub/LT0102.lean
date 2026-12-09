/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0102 · Çapraz simetri (kesik fark): x·(y−yz) = y·(x−xz)

`x * (y - (y * z)) = y * (x - (x * z))`

Günlük keşif 2026-12-09, aday 7. Mathlib taraması: yok.

---
id: LT-0102
name: LemmaTree.Nat.mul_sub_mul_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, simetri]
---
-/

namespace LemmaTree.Nat

/-- Çapraz simetri (kesik fark): x·(y−yz) = y·(x−xz): `x * (y - (y * z)) = y * (x - (x * z))` -/
theorem mul_sub_mul_symm (x y z : Nat) :
    x * (y - (y * z)) = y * (x - (x * z)) := by
  omega

end LemmaTree.Nat
