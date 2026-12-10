/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0209 · İkili toplamların minimumu: y ile z'nin yer değiştirmesi

`min (x + y) (z + min x y) = min (x + z) (y + min x z)`

Günlük keşif 2026-12-09-11, aday 2. Mathlib taraması: yok.

İki yan da `min (x + y) (min (x + z) (y + z))`, yani üç ikili toplamın en küçüğüdür; bu yüzden `y` ile `z` yer değiştirebilir.

---
id: LT-0209
name: LemmaTree.Nat.min_add_add_min_comm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kesif-motoru-v1
mathlib: none
tags: [min, add]
---
-/

namespace LemmaTree.Nat

/-- İkili toplamların minimumu: y ile z'nin yer değiştirmesi: `min (x + y) (z + min x y) = min (x + z) (y + min x z)` -/
theorem min_add_add_min_comm (x y z : Nat) :
    min (x + y) (z + min x y) = min (x + z) (y + min x z) := by
  omega

end LemmaTree.Nat
