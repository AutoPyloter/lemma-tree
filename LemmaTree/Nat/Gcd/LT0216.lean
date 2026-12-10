/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0122

/-!
# LT-0216 · Türetilmiş: LT-0062 + LT-0122

`(Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (x * ((x + y) + y)))`

Türetme motoru LT-0062, LT-0122 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0216
name: LemmaTree.Nat.turet_189b0c25
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-10
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0062 + LT-0122: `(Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (x * ((x + y) + y)))` -/
theorem turet_189b0c25 (x y : Nat) :
    (Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (x * ((x + y) + y))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y x)).trans (LemmaTree.Nat.gcd_add_mul_comm_eq_gcd_mul_add_add x y)

end LemmaTree.Nat
