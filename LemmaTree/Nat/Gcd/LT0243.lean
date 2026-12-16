/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0164

/-!
# LT-0243 · Türetilmiş: LT-0067 + LT-0164

`(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))`

Türetme motoru LT-0067, LT-0164 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0243
name: LemmaTree.Nat.turet_928cb09b
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-16
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0067 + LT-0164: `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` -/
theorem turet_928cb09b (x y : Nat) :
    (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) := by
  exact ((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y y)).trans (LemmaTree.Nat.turet_40766333 x y)

end LemmaTree.Nat
