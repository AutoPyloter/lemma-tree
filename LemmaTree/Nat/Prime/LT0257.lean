/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0181
import LemmaTree.Nat.Prime.LT0194

/-!
# LT-0257 · Türetilmiş: LT-0181 + LT-0194

`(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (Nat.lcm x y))`

Türetme motoru LT-0181, LT-0194 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0257
name: LemmaTree.Nat.turet_f596e007
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-18
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0181 + LT-0194: `(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (Nat.lcm x y))` -/
theorem turet_f596e007 (x y z : Nat) :
    (Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (Nat.lcm x y)) := by
  exact ((LemmaTree.Nat.minFac_eq_minFac_mul_gcd (x * y) z).symm).trans (LemmaTree.Nat.minFac_mul_eq_minFac_lcm x y)

end LemmaTree.Nat
