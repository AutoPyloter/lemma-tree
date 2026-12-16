/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0220

/-!
# LT-0240 · Türetilmiş: LT-0067 + LT-0220

`(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))`

Türetme motoru LT-0067, LT-0220 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0240
name: LemmaTree.Nat.turet_942fcc05
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-16
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0220: `(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` -/
theorem turet_942fcc05 (x y : Nat) :
    (Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) := by
  exact ((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x x).symm).trans (LemmaTree.Nat.turet_6be6abb8 x y x)

end LemmaTree.Nat
