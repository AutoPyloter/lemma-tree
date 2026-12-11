/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0223 · Türetilmiş: LT-0067 + LT-0062 + LT-0166

`(Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (y % (x + y))))`

Türetme motoru LT-0067, LT-0062, LT-0166 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0223
name: LemmaTree.Nat.turet_5cb800e6
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-11
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0062 + LT-0166: `(Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (y % (x + y))))` -/
theorem turet_5cb800e6 (x y : Nat) :
    (Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (y % (x + y)))) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x y).symm).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y y)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) y y)

end LemmaTree.Nat
