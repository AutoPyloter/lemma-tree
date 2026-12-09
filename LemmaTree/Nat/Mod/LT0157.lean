/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0157 · Çapraz kalanlar: (x mod y) mod (y mod x)

`(x % y) % (y % x) = (x % (y % x)) % y`

Günlük keşif 2026-12-09-mod-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0157
name: LemmaTree.Nat.mod_mod_mod_swap
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod]
---
-/

namespace LemmaTree.Nat

/-- Çapraz kalanlar: (x mod y) mod (y mod x): `(x % y) % (y % x) = (x % (y % x)) % y` -/
theorem mod_mod_mod_swap (x y : Nat) :
    (x % y) % (y % x) = (x % (y % x)) % y := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  rcases lt_trichotomy x y with h | rfl | h
  · rw [Nat.mod_eq_of_lt h]
    rcases Nat.eq_zero_or_pos (y % x) with h0 | hp
    · rw [h0, Nat.mod_zero]; exact (Nat.mod_eq_of_lt h).symm
    · have := Nat.mod_lt x hp
      have := Nat.mod_lt y hx
      rw [Nat.mod_eq_of_lt (show x % (y % x) < y by omega)]
  · simp
  · rw [Nat.mod_eq_of_lt h, Nat.mod_mod]

end LemmaTree.Nat
