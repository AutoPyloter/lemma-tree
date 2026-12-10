/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0210 · Koşulsuz toplama–kesik çıkarma birleşmesi (max biçimi)

`x + (y - z) = (x + max y z) - z`

Günlük keşif 2026-12-09-2, aday 3. Mathlib taraması: yok.

Mathlib'deki `add_tsub_assoc_of_le` (`c ≤ b → a + b - c = a + (b - c)`) yalnızca koşullu hâli verir; burada `max y z` sayesinde koşul gerekmez.

---
id: LT-0210
name: LemmaTree.Nat.add_sub_eq_add_max_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, add]
---
-/

namespace LemmaTree.Nat

/-- Koşulsuz toplama–kesik çıkarma birleşmesi (max biçimi): `x + (y - z) = (x + max y z) - z` -/
theorem add_sub_eq_add_max_sub (x y z : Nat) :
    x + (y - z) = (x + max y z) - z := by
  omega

end LemmaTree.Nat
