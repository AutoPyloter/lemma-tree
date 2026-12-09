/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0195 · Öklid adımı: ebob(x, max x y) = ebob(x, y − x)

`Nat.gcd x (max x y) = Nat.gcd x (y - x)`

Verime göre seçilen keşif oturumu (−, max, ebob, φ) buldu, 100 bin sayısal testi geçti; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0195
name: LemmaTree.Nat.gcd_max_eq_gcd_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [ebob, max, tsub]
---
-/

namespace LemmaTree.Nat

/-- Öklid adımı: ebob(x, max x y) = ebob(x, y − x): `Nat.gcd x (max x y) = Nat.gcd x (y - x)` -/
theorem gcd_max_eq_gcd_tsub (x y : Nat) :
    Nat.gcd x (max x y) = Nat.gcd x (y - x) := by
  rcases le_total x y with h | h
  · rw [max_eq_right h, Nat.gcd_sub_self_right h]
  · rw [max_eq_left h, Nat.sub_eq_zero_of_le h, Nat.gcd_self, Nat.gcd_zero_right]

end LemmaTree.Nat
