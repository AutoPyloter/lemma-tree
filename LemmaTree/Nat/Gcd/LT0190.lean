/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0166
import LemmaTree.Nat.Gcd.LT0175

/-!
# LT-0190 · Türetilmiş: LT-0062 + LT-0166 + LT-0175

`(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (x % (x + y))))`

Türetme motoru LT-0062, LT-0166, LT-0175 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0190
name: LemmaTree.Nat.turet_1dfeadfc
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0166 + LT-0175: `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (x % (x + y))))` -/
theorem turet_1dfeadfc (x y : Nat) :
    (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (x % (x + y)))) := by
  exact (((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) x y)).trans (LemmaTree.Nat.gcd_add_mul_mod_symm x y)

end LemmaTree.Nat
