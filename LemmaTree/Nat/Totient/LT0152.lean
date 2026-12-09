/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Totient.LT0149
import LemmaTree.Nat.Totient.LT0129

/-!
# LT-0152 · φ(2x) = φ(x) · ebob(x, 2)

`Nat.totient (x * 2) = Nat.totient x * Nat.gcd x 2`

LT-0149 ve LT-0129'un zincirlenmesiyle elde edildi (aynı varsayım phi-f oturumunda da sayısal olarak bulunmuştu). x tekse φ(2x) = φ(x), çiftse 2φ(x) sonucunun tek satırlık biçimi. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0152
name: LemmaTree.Nat.totient_mul_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, totient, parite]
---
-/

namespace LemmaTree.Nat

/-- φ(2x) = φ(x) · ebob(x, 2): `Nat.totient (x * 2) = Nat.totient x * Nat.gcd x 2` -/
theorem totient_mul_two (x : Nat) :
    Nat.totient (x * 2) = Nat.totient x * Nat.gcd x 2 := by
  exact (LemmaTree.Nat.totient_mul_two_eq_totient_mul_gcd x).trans (LemmaTree.Nat.totient_mul_gcd x 2)

end LemmaTree.Nat
