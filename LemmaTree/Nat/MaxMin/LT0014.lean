/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# LT-0014 · Kıstırma (clamp) — sıra değişimi

`max x (min y (x + z)) = min (max x y) (x + z)`

Keşif motoru v1 çıktısında 106 numaralı yasa; Mathlib'de `exact?` ile bulunamadı.

---
id: LT-0014
name: LemmaTree.Nat.max_min_add_eq_min_max_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [max, min, clamp]
---
-/

namespace LemmaTree.Nat

/-- Kıstırma (clamp) — sıra değişimi: `max x (min y (x + z)) = min (max x y) (x + z)` -/
theorem max_min_add_eq_min_max_add (x y z : Nat) :
    max x (min y (x + z)) = min (max x y) (x + z) := by
  omega

end LemmaTree.Nat
