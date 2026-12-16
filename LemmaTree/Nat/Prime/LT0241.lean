/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0221
import LemmaTree.Nat.Prime.LT0187

/-!
# LT-0241 · Türetilmiş: LT-0221 + LT-0187

`(Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (y + (x + y)))`

Türetme motoru LT-0221, LT-0187 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0241
name: LemmaTree.Nat.turet_db5a97bf
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-16
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0221 + LT-0187: `(Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (y + (x + y)))` -/
theorem turet_db5a97bf (x y : Nat) :
    (Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (y + (x + y))) := by
  exact ((LemmaTree.Nat.turet_e351c147 x y).symm).trans (LemmaTree.Nat.gcd_minFac_eq_gcd_minFac_add y (x + y))

end LemmaTree.Nat
