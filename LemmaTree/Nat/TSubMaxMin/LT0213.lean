/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0213 · Koşulsuz iç içe kesik çıkarma (min biçimi)

`x - (y - z) = min x ((x + z) - y)`

Günlük keşif 2026-12-09-gece11, aday 5. Mathlib taraması: yok.

Mathlib'deki `tsub_tsub_assoc` (`c ≤ b → b ≤ a → a - (b - c) = a - b + c`) iki koşul ister; bu biçim koşulsuzdur. LT-0010'un (`(x + z) - max y z`) min karşılığıdır.

---
id: LT-0213
name: LemmaTree.Nat.sub_sub_eq_min_add_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kesif-motoru-v1
mathlib: none
tags: [tsub, min]
---
-/

namespace LemmaTree.Nat

/-- Koşulsuz iç içe kesik çıkarma (min biçimi): `x - (y - z) = min x ((x + z) - y)` -/
theorem sub_sub_eq_min_add_sub (x y z : Nat) :
    x - (y - z) = min x ((x + z) - y) := by
  omega

end LemmaTree.Nat
