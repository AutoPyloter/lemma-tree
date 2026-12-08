/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0013 · Kıstırma (clamp) — toplam biçimi

`max x (min y (x + z)) = x + min z (y - x)`

Keşif motoru v1 çıktısında 105 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0013
name: LemmaTree.Nat.max_min_add_eq_add_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Kıstırma (clamp) — toplam biçimi: `max x (min y (x + z)) = x + min z (y - x)` -/
theorem max_min_add_eq_add_min_sub (x y z : Nat) :
    max x (min y (x + z)) = x + min z (y - x) := by
  omega

end LemmaTree.Nat
