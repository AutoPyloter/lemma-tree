/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0021
import LemmaTree.Nat.Gcd.LT0063

/-!
# LT-0110 · Max eksi min, iki kesik farkın EBOB'u

`max x y - min x y = Nat.gcd (x - y) (y - x)`

Türetme motoru (scripts/turet.py) LT-0021 ve LT-0063 lemmalarını zincirleyerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0110
name: LemmaTree.Nat.max_tsub_min_eq_gcd_tsub_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme]
---
-/

namespace LemmaTree.Nat

/-- Max eksi min, iki kesik farkın EBOB'u: `max x y - min x y = Nat.gcd (x - y) (y - x)` -/
theorem max_tsub_min_eq_gcd_tsub_tsub (x y : Nat) :
    max x y - min x y = Nat.gcd (x - y) (y - x) := by
  exact (LemmaTree.Nat.sub_add_sub_eq_max_sub_min_self x y).symm.trans (LemmaTree.Nat.sub_add_sub_eq_gcd_sub_sub x y)

end LemmaTree.Nat
