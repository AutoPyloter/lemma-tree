/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0070
import LemmaTree.Nat.Gcd.LT0068

/-!
# LT-0237 · Türetilmiş: LT-0070 + LT-0068

`(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (Nat.gcd (x + y) x)))`

Türetme motoru LT-0070, LT-0068 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0237
name: LemmaTree.Nat.turet_68e7f74c
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-15
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0070 + LT-0068: `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (Nat.gcd (x + y) x)))` -/
theorem turet_68e7f74c (x y : Nat) :
    (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (Nat.gcd (x + y) x))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul_self x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) x x)

end LemmaTree.Nat
