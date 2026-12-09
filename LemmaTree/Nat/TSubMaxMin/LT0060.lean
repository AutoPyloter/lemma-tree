/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0015
import LemmaTree.Nat.TSubMaxMin.LT0050

/-!
# LT-0060 · Alttan kıstırmanın iki biçiminin birleşimi

`max (min x y) (x - z) = x - min z (x - y)`

LT-0050 ile LT-0015 aynı ifadeyi iki şekilde yazar; bu lemma ikisini doğrudan bağlar. y'yi [x−z, x] aralığına sıkıştırmanın kapalı biçimi.

---
id: LT-0060
name: LemmaTree.Nat.max_min_sub_eq_sub_min_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [tsub, max, min, clamp, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Alttan kıstırmanın iki biçiminin birleşimi: `max (min x y) (x - z) = x - min z (x - y)` -/
theorem max_min_sub_eq_sub_min_sub (x y z : Nat) :
    max (min x y) (x - z) = x - min z (x - y) := by
  rw [← min_max_sub_eq_max_min_sub, min_max_sub_eq_sub_min_sub]

end LemmaTree.Nat
