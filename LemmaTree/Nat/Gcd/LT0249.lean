/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0165

/-!
# LT-0249 · Türetilmiş: LT-0067 + LT-0165

`(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))`

Türetme motoru LT-0067, LT-0165 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0249
name: LemmaTree.Nat.turet_dc10324f
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-17
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0165: `(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` -/
theorem turet_dc10324f (x y : Nat) :
    (Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y))) := by
  exact ((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y x).symm).trans (LemmaTree.Nat.turet_31ef42b7 x y)

end LemmaTree.Nat
