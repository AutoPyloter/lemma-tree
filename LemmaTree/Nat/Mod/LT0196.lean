/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0196 · x ve y, farklarına göre aynı kalanı verir (max 1 ile)

`x % max 1 (x - y) = y % max 1 (x - y)`

Verime göre seçilen keşif oturumu (−, max, mod) buldu, 100 bin sayısal testi geçti; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0196
name: LemmaTree.Nat.mod_max_one_tsub_eq
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [mod, tsub, max]
---
-/

namespace LemmaTree.Nat

/-- x ve y, farklarına göre aynı kalanı verir (max 1 ile): `x % max 1 (x - y) = y % max 1 (x - y)` -/
theorem mod_max_one_tsub_eq (x y : Nat) :
    x % max 1 (x - y) = y % max 1 (x - y) := by
  rcases le_total x y with h | h
  · rw [Nat.sub_eq_zero_of_le h, max_eq_left (Nat.zero_le 1), Nat.mod_one, Nat.mod_one]
  · rcases Nat.eq_or_lt_of_le h with e | hlt
    · subst e; simp
    · have key : (y + (x - y)) % (x - y) = y % (x - y) := Nat.add_mod_right y (x - y)
      rw [show y + (x - y) = x by omega] at key
      rw [max_eq_right (by omega : 1 ≤ x - y), key]

end LemmaTree.Nat
