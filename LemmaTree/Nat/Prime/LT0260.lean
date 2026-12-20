/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0181
import LemmaTree.Nat.Prime.LT0185

/-!
# LT-0260 · Türetilmiş: LT-0181 + LT-0185

`(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (x * (Nat.minFac y)))`

Türetme motoru LT-0181, LT-0185 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0260
name: LemmaTree.Nat.turet_05959a9d
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-20
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0181 + LT-0185: `(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (x * (Nat.minFac y)))` -/
theorem turet_05959a9d (x y z : Nat) :
    (Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (x * (Nat.minFac y))) := by
  exact ((LemmaTree.Nat.minFac_eq_minFac_mul_gcd (x * y) z).symm).trans (LemmaTree.Nat.minFac_mul_eq_minFac_mul_minFac x y)

end LemmaTree.Nat
