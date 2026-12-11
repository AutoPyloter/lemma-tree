/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0185
import LemmaTree.Nat.Prime.LT0194

/-!
# LT-0222 · Türetilmiş: LT-0185 + LT-0194

`(Nat.minFac ((min x y) * (Nat.minFac (x + y)))) = (Nat.minFac (Nat.lcm (min x y) (x + y)))`

Türetme motoru LT-0185, LT-0194 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0222
name: LemmaTree.Nat.turet_5a1f6462
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-11
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0185 + LT-0194: `(Nat.minFac ((min x y) * (Nat.minFac (x + y)))) = (Nat.minFac (Nat.lcm (min x y) (x + y)))` -/
theorem turet_5a1f6462 (x y : Nat) :
    (Nat.minFac ((min x y) * (Nat.minFac (x + y)))) = (Nat.minFac (Nat.lcm (min x y) (x + y))) := by
  exact ((LemmaTree.Nat.minFac_mul_eq_minFac_mul_minFac (min x y) (x + y)).symm).trans (LemmaTree.Nat.minFac_mul_eq_minFac_lcm (min x y) (x + y))

end LemmaTree.Nat
