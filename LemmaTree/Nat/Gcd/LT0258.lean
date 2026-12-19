/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0007
import LemmaTree.Nat.Gcd.LT0096

/-!
# LT-0258 · Türetilmiş: LT-0007 + LT-0096

`((max y ((x - y) + x)) - x) = (Nat.gcd (x - y) (y - x))`

Türetme motoru LT-0007, LT-0096 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0258
name: LemmaTree.Nat.turet_36a15bca
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-19
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0007 + LT-0096: `((max y ((x - y) + x)) - x) = (Nat.gcd (x - y) (y - x))` -/
theorem turet_36a15bca (x y : Nat) :
    ((max y ((x - y) + x)) - x) = (Nat.gcd (x - y) (y - x)) := by
  exact ((LemmaTree.Nat.max_sub_eq_max_add_sub (x - y) y x).symm).trans (LemmaTree.Nat.max_sub_sub_eq_gcd_sub_sub x y)

end LemmaTree.Nat
