/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0013
import LemmaTree.Nat.MaxMin.LT0014

/-!
# LT-0059 · Kıstırmanın iki biçiminin birleşimi

`min (max x y) (x + z) = x + min z (y - x)`

Aynı kıstırma ifadesinin iki farklı yazılışı (LT-0013, LT-0014) eşitlenir: y'yi [x, x+z] aralığına sıkıştırmak = x'e, aşan kısmın z ile kırpılmışını eklemek.

---
id: LT-0059
name: LemmaTree.Nat.min_max_add_eq_add_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, clamp, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Kıstırmanın iki biçiminin birleşimi: `min (max x y) (x + z) = x + min z (y - x)` -/
theorem min_max_add_eq_add_min_sub (x y z : Nat) :
    min (max x y) (x + z) = x + min z (y - x) := by
  rw [← max_min_add_eq_min_max_add, max_min_add_eq_add_min_sub]

end LemmaTree.Nat
