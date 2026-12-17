/-
Copyright (c) 2026 Lemma Ağacı türetme motoru. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0226
import LemmaTree.Nat.Gcd.LT0229

/-!
# LT-0250 · Türetilmiş: LT-0226 + LT-0229

`(Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y))))`

Türetme motoru LT-0226, LT-0229 lemmalarını 2 adımlık en kısa zincirle birleştirerek buldu ve otomatik ekledi. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0250
name: LemmaTree.Nat.turet_c4b50525
author: Lemma Ağacı türetme motoru
github: AutoPyloter
date: 2026-12-17
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, otomatik]
---
-/

namespace LemmaTree.Nat

/-- Türetilmiş: LT-0226 + LT-0229: `(Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y))))` -/
theorem turet_c4b50525 (x y : Nat) :
    (Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y)))) := by
  exact ((LemmaTree.Nat.turet_39a002ff x y x).symm).trans (LemmaTree.Nat.turet_71a3df75 x y)

end LemmaTree.Nat
