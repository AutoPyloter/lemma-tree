/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0089 · Ters yöndeki fark hep sıfırdır

`x - y = (x - y) - (y - x)`

Günlük keşif 2026-12-09-gece18, aday 6. Mathlib taraması: yok.

---
id: LT-0089
name: LemmaTree.Nat.sub_eq_sub_sub_sub_rev
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, mutlak-fark]
---
-/

namespace LemmaTree.Nat

/-- Ters yöndeki fark hep sıfırdır: `x - y = (x - y) - (y - x)` -/
theorem sub_eq_sub_sub_sub_rev (x y : Nat) :
    x - y = (x - y) - (y - x) := by
  omega

end LemmaTree.Nat
