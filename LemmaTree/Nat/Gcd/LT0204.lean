/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0164
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0204 · Türetilmiş: LT-0164 + LT-0067 + LT-0166

`(Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) = (Nat.gcd (x + y) (y * (y % (x + y))))`

Türetme motoru LT-0164, LT-0067, LT-0166 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0204
name: LemmaTree.Nat.turet_80b014b7
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-10
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0164 + LT-0067 + LT-0166: `(Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` -/
theorem turet_80b014b7 (x y : Nat) :
    (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) = (Nat.gcd (x + y) (y * (y % (x + y)))) := by
  exact (((LemmaTree.Nat.turet_40766333 x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) y y)

end LemmaTree.Nat
