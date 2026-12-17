/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0182
import LemmaTree.Nat.Prime.LT0185

/-!
# LT-0254 · Türetilmiş: LT-0182 + LT-0185

`(Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (x * (Nat.minFac y)))`

Türetme motoru LT-0182, LT-0185 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0254
name: LemmaTree.Nat.turet_7926fc5f
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-17
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0182 + LT-0185: `(Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (x * (Nat.minFac y)))` -/
theorem turet_7926fc5f (x y z : Nat) :
    (Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (x * (Nat.minFac y))) := by
  exact ((LemmaTree.Nat.minFac_eq_minFac_mul_gcd_minFac (x * y) z).symm).trans (LemmaTree.Nat.minFac_mul_eq_minFac_mul_minFac x y)

end LemmaTree.Nat
