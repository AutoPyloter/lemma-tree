/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0156 · Kalan, bölüm en az 1 iken farkı aşmaz

`x % (1 - (y - x)) = (x % y) - (x - y)`

Günlük keşif 2026-12-09-mod-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0156
name: LemmaTree.Nat.mod_one_tsub_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, tsub]
---
-/

namespace LemmaTree.Nat

/-- Kalan, bölüm en az 1 iken farkı aşmaz: `x % (1 - (y - x)) = (x % y) - (x - y)` -/
theorem mod_one_tsub_tsub (x y : Nat) :
    x % (1 - (y - x)) = (x % y) - (x - y) := by
  rcases Nat.lt_or_ge x y with h | h
  · rw [show 1 - (y - x) = 0 by omega, Nat.mod_zero, Nat.mod_eq_of_lt h]
    omega
  · rw [show 1 - (y - x) = 1 by omega, Nat.mod_one]
    rcases Nat.eq_zero_or_pos y with rfl | hy
    · simp
    · have := Nat.mod_add_div x y
      have : 1 ≤ x / y := (Nat.le_div_iff_mul_le hy).2 (by omega)
      have : y ≤ y * (x / y) := Nat.le_mul_of_pos_right y this
      omega

end LemmaTree.Nat
