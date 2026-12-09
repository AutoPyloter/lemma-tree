/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Dist.LT0032
import LemmaTree.Nat.TSubMaxMin.LT0019
import LemmaTree.Nat.Gcd.LT0114

/-!
# LT-0121 · Mutlak fark artı min, bir EBOB olarak

`max (x - y) (y - x) + min x y = Nat.gcd (max x y) (x * (max x y + y))`

Türetme motoru v2 (tur 4) LT-0032, LT-0019, LT-0114 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0121
name: LemmaTree.Nat.dist_add_min_eq_gcd_max_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Mutlak fark artı min, bir EBOB olarak: `max (x - y) (y - x) + min x y = Nat.gcd (max x y) (x * (max x y + y))` -/
theorem dist_add_min_eq_gcd_max_mul (x y : Nat) :
    max (x - y) (y - x) + min x y = Nat.gcd (max x y) (x * (max x y + y)) := by
  exact (((LemmaTree.Nat.max_sub_sub_add_min x y)).trans (LemmaTree.Nat.max_eq_add_sub_min x y)).trans (LemmaTree.Nat.add_tsub_min_eq_gcd_max_mul x y)

end LemmaTree.Nat
