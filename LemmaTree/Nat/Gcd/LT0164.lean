/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0113

/-!
# LT-0164 · Türetilmiş: LT-0067 + LT-0062 + LT-0068 + LT-0113

`(Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))`

Türetme motoru LT-0067, LT-0062, LT-0068, LT-0113 lemmalarını 4 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0164
name: LemmaTree.Nat.turet_40766333
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-4, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0062 + LT-0068 + LT-0113: `(Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` -/
theorem turet_40766333 (x y : Nat) :
    (Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) := by
  exact ((((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y y).symm).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) x y)).trans (LemmaTree.Nat.gcd_add_mul_gcd_symm x y)

end LemmaTree.Nat
