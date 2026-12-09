/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0103 · Çapraz simetri (ters fark): x·(yz−y) = y·(xz−x)

`x * ((y * z) - y) = y * ((x * z) - x)`

Günlük keşif 2026-12-09, aday 9. Mathlib taraması: yok.

---
id: LT-0103
name: LemmaTree.Nat.mul_mul_sub_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [mul, tsub, simetri]
---
-/

namespace LemmaTree.Nat

/-- Çapraz simetri (ters fark): x·(yz−y) = y·(xz−x): `x * ((y * z) - y) = y * ((x * z) - x)` -/
theorem mul_mul_sub_symm (x y z : Nat) :
    x * ((y * z) - y) = y * ((x * z) - x) := by
  omega

end LemmaTree.Nat
