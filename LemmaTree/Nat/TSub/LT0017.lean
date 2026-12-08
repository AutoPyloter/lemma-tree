/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0017 · İki katın kesik farkı

`(x + x) - (y + y) = (x - y) + (x - y)`

Keşif motoru v1 çıktısında 126 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0017
name: LemmaTree.Nat.add_self_sub_add_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub]
---
-/

namespace LemmaTree.Nat

/-- İki katın kesik farkı: `(x + x) - (y + y) = (x - y) + (x - y)` -/
theorem add_self_sub_add_self (x y : Nat) :
    (x + x) - (y + y) = (x - y) + (x - y) := by
  omega

end LemmaTree.Nat
