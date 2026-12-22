/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0225
import LemmaTree.Nat.Gcd.LT0262

/-!
# LT-0263 · Türetilmiş: LT-0225 + LT-0262

`((Nat.gcd x (x - y)) * (Nat.gcd y (y - x))) = ((Nat.gcd x (min x y)) * (Nat.gcd y (min x y)))`

Türetme motoru LT-0225, LT-0262 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0263
name: LemmaTree.Nat.turet_49fe3c83
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-22
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0225 + LT-0262: `((Nat.gcd x (x - y)) * (Nat.gcd y (y - x))) = ((Nat.gcd x (min x y)) * (Nat.gcd y (min x y)))` -/
theorem turet_49fe3c83 (x y : Nat) :
    ((Nat.gcd x (x - y)) * (Nat.gcd y (y - x))) = ((Nat.gcd x (min x y)) * (Nat.gcd y (min x y))) := by
  exact ((LemmaTree.Nat.gcd_tsub_mul_gcd_tsub_eq_gcd_mul_min x y)).trans (LemmaTree.Nat.gcd_min_mul_gcd_min_eq_gcd_mul_min x y).symm

end LemmaTree.Nat
