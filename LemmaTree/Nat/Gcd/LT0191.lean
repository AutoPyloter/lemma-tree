/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0112
import LemmaTree.Nat.Gcd.LT0068
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0191 · Türetilmiş: LT-0112 + LT-0068 + LT-0166

`(Nat.gcd z (x * (z + (z + (max x y))))) = (Nat.gcd z (x * ((max x y) % z)))`

Türetme motoru LT-0112, LT-0068, LT-0166 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0191
name: LemmaTree.Nat.turet_e458f7de
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0112 + LT-0068 + LT-0166: `(Nat.gcd z (x * (z + (z + (max x y))))) = (Nat.gcd z (x * ((max x y) % z)))` -/
theorem turet_e458f7de (x y z : Nat) :
    (Nat.gcd z (x * (z + (z + (max x y))))) = (Nat.gcd z (x * ((max x y) % z))) := by
  exact (((LemmaTree.Nat.gcd_mul_two_add_eq_gcd_mul_gcd z (max x y) x)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd z x (max x y)).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod z x (max x y))

end LemmaTree.Nat
