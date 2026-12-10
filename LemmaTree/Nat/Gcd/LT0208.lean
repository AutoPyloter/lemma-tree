/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0067

/-!
# LT-0208 · Türetilmiş: LT-0062 + LT-0067

`(Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (x * ((x + y) + x)))`

Türetme motoru LT-0062, LT-0067 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0208
name: LemmaTree.Nat.turet_3a4a80ce
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-10
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0067: `(Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (x * ((x + y) + x)))` -/
theorem turet_3a4a80ce (x y : Nat) :
    (Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (x * ((x + y) + x))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y x).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x x)

end LemmaTree.Nat
