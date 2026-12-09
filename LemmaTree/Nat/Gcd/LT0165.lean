/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0070
import LemmaTree.Nat.Gcd.LT0068

/-!
# LT-0165 · Türetilmiş: LT-0062 + LT-0070 + LT-0068

`(Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))`

Türetme motoru LT-0062, LT-0070, LT-0068 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0165
name: LemmaTree.Nat.turet_31ef42b7
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0070 + LT-0068: `(Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` -/
theorem turet_31ef42b7 (x y : Nat) :
    (Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y))) := by
  exact (((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y x).symm).trans (LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul_self x y)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) y y)

end LemmaTree.Nat
