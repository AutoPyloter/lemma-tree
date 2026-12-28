/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Mod.LT0251

/-!
# LT-0268 · x mod min(x,y) = (x - y) mod y

`x % min x y = (x - y) % y`

Mathlib'deki `Nat.mod_eq_sub_mod` (`y ≤ x` koşuluyla `x % y = (x - y) % y`) lemmasının koşulsuz biçimi: koşul yerine soldaki bölen min(x,y) olur. Günlük keşif 2026-12-28-8'in 16. adayıydı; otomatik taktikler kanıtlayamamıştı. LT-0251 (x mod min(x,y) = max(x,y) mod y) ile max(x,y) = (x - y) + y birleştirilerek kanıtlandı.

---
id: LT-0268
name: LemmaTree.Nat.mod_min_eq_tsub_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-28
method: elle-turetim
mathlib: none
tags: [mod, min, tsub, turetim]
---
-/

namespace LemmaTree.Nat

/-- x mod min(x,y) = (x - y) mod y: `x % min x y = (x - y) % y` -/
theorem mod_min_eq_tsub_mod (x y : Nat) :
    x % min x y = (x - y) % y := by
  rw [mod_min_eq_max_mod, ← Nat.sub_add_eq_max, Nat.add_mod_right]

end LemmaTree.Nat
