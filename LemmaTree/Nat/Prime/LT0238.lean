/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0186
import LemmaTree.Nat.Prime.LT0183

/-!
# LT-0238 · Türetilmiş: LT-0186 + LT-0183

`(Nat.gcd x (Nat.minFac (x + y))) = (Nat.minFac (Nat.gcd y (Nat.minFac (x + y))))`

Türetme motoru LT-0186, LT-0183 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0238
name: LemmaTree.Nat.turet_833605bb
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-15
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0186 + LT-0183: `(Nat.gcd x (Nat.minFac (x + y))) = (Nat.minFac (Nat.gcd y (Nat.minFac (x + y))))` -/
theorem turet_833605bb (x y : Nat) :
    (Nat.gcd x (Nat.minFac (x + y))) = (Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) := by
  exact ((LemmaTree.Nat.gcd_minFac_add_symm x y)).trans (LemmaTree.Nat.gcd_minFac_eq_minFac_gcd y (x + y))

end LemmaTree.Nat
