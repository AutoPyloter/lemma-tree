/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0240
import LemmaTree.Nat.Gcd.LT0164

/-!
# LT-0248 · Türetilmiş: LT-0240 + LT-0164

`(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * ((x + y) + y)))`

Türetme motoru LT-0240, LT-0164 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0248
name: LemmaTree.Nat.turet_78b2e5e9
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-17
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0240 + LT-0164: `(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * ((x + y) + y)))` -/
theorem turet_78b2e5e9 (x y : Nat) :
    (Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * ((x + y) + y))) := by
  exact ((LemmaTree.Nat.turet_942fcc05 x y)).trans (LemmaTree.Nat.turet_40766333 x y).symm

end LemmaTree.Nat
