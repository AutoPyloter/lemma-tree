/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0063
import LemmaTree.Nat.TSubMaxMin.LT0210

/-!
# LT-0242 · Türetilmiş: LT-0063 + LT-0210

`(Nat.gcd (x - y) (y - x)) = (((x - y) + (max y x)) - x)`

Türetme motoru LT-0063, LT-0210 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0242
name: LemmaTree.Nat.turet_a8645579
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-16
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0063 + LT-0210: `(Nat.gcd (x - y) (y - x)) = (((x - y) + (max y x)) - x)` -/
theorem turet_a8645579 (x y : Nat) :
    (Nat.gcd (x - y) (y - x)) = (((x - y) + (max y x)) - x) := by
  exact ((LemmaTree.Nat.sub_add_sub_eq_gcd_sub_sub x y).symm).trans (LemmaTree.Nat.add_sub_eq_add_max_sub (x - y) y x)

end LemmaTree.Nat
