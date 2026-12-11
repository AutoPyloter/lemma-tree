/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0218 · Türetilmiş: LT-0068 + LT-0062 + LT-0166

`(Nat.gcd (x + y) (x * (Nat.gcd (x + y) z))) = (Nat.gcd (x + y) (y * (z % (x + y))))`

Türetme motoru LT-0068, LT-0062, LT-0166 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0218
name: LemmaTree.Nat.turet_26f7d8cb
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-11
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0068 + LT-0062 + LT-0166: `(Nat.gcd (x + y) (x * (Nat.gcd (x + y) z))) = (Nat.gcd (x + y) (y * (z % (x + y))))` -/
theorem turet_26f7d8cb (x y z : Nat) :
    (Nat.gcd (x + y) (x * (Nat.gcd (x + y) z))) = (Nat.gcd (x + y) (y * (z % (x + y)))) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) x z).symm).trans (LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y z)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) y z)

end LemmaTree.Nat
