/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0176

/-!
# LT-0231 · Türetilmiş: LT-0067 + LT-0062 + LT-0176

`(Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (x * (x % (x + y))))`

Türetme motoru LT-0067, LT-0062, LT-0176 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0231
name: LemmaTree.Nat.turet_3b2198d0
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-13
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0062 + LT-0176: `(Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (x * (x % (x + y))))` -/
theorem turet_3b2198d0 (x y : Nat) :
    (Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (x * (x % (x + y)))) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y y).symm).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y y).symm).trans (LemmaTree.Nat.gcd_add_mul_eq_gcd_add_mul_mod_self x y)

end LemmaTree.Nat
