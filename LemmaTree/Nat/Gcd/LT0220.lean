/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0068

/-!
# LT-0220 · Türetilmiş: LT-0062 + LT-0068

`(Nat.gcd (x + y) (x * z)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))`

Türetme motoru LT-0062, LT-0068 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0220
name: LemmaTree.Nat.turet_6be6abb8
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-11
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0068: `(Nat.gcd (x + y) (x * z)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))` -/
theorem turet_6be6abb8 (x y z : Nat) :
    (Nat.gcd (x + y) (x * z)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y z)).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_gcd (x + y) y z)

end LemmaTree.Nat
