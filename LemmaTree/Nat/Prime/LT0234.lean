/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0183
import LemmaTree.Nat.Prime.LT0221

/-!
# LT-0234 · Türetilmiş: LT-0183 + LT-0221

`(Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y)))`

Türetme motoru LT-0183, LT-0221 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0234
name: LemmaTree.Nat.turet_9a7f49a6
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-15
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0183 + LT-0221: `(Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y)))` -/
theorem turet_9a7f49a6 (x y : Nat) :
    (Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) := by
  exact ((LemmaTree.Nat.gcd_minFac_eq_minFac_gcd y (x + y)).symm).trans (LemmaTree.Nat.turet_e351c147 x y)

end LemmaTree.Nat
