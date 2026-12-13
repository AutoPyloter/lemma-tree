/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0185
import LemmaTree.Nat.Prime.LT0194

/-!
# LT-0230 · Türetilmiş: LT-0185 + LT-0194

`(Nat.minFac ((max x y) * (Nat.minFac z))) = (Nat.minFac (Nat.lcm (max x y) z))`

Türetme motoru LT-0185, LT-0194 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0230
name: LemmaTree.Nat.turet_f655323e
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-13
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0185 + LT-0194: `(Nat.minFac ((max x y) * (Nat.minFac z))) = (Nat.minFac (Nat.lcm (max x y) z))` -/
theorem turet_f655323e (x y z : Nat) :
    (Nat.minFac ((max x y) * (Nat.minFac z))) = (Nat.minFac (Nat.lcm (max x y) z)) := by
  exact ((LemmaTree.Nat.minFac_mul_eq_minFac_mul_minFac (max x y) z).symm).trans (LemmaTree.Nat.minFac_mul_eq_minFac_lcm (max x y) z)

end LemmaTree.Nat
