/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0204

/-!
# LT-0229 · Türetilmiş: LT-0067 + LT-0068 + LT-0204

`(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (y % (x + y))))`

Türetme motoru LT-0067, LT-0068, LT-0204 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0229
name: LemmaTree.Nat.turet_71a3df75
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-13
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0068 + LT-0204: `(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` -/
theorem turet_71a3df75 (x y : Nat) :
    (Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (y % (x + y)))) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y x).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) y x)).trans (LemmaTree.Nat.turet_80b014b7 x y)

end LemmaTree.Nat
