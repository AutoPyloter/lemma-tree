/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0248

/-!
# LT-0255 · Türetilmiş: LT-0067 + LT-0248

`(Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + y)))`

Türetme motoru LT-0067, LT-0248 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0255
name: LemmaTree.Nat.turet_578a9d3a
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-18
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0248: `(Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + y)))` -/
theorem turet_578a9d3a (x y : Nat) :
    (Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + y))) := by
  exact ((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x x)).trans (LemmaTree.Nat.turet_78b2e5e9 x y)

end LemmaTree.Nat
