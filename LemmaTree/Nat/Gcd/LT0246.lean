/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0246 · Türetilmiş: LT-0062 + LT-0166

`(Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * (z % (x + y))))`

Türetme motoru LT-0062, LT-0166 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0246
name: LemmaTree.Nat.turet_2162753f
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-16
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0166: `(Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * (z % (x + y))))` -/
theorem turet_2162753f (x y z : Nat) :
    (Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * (z % (x + y)))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y z).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) x z)

end LemmaTree.Nat
