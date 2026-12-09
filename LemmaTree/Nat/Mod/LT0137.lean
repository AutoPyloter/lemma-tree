/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0137 · Kalanın min'i, 0/1 çarpanıyla

`min x (y % x) = min x 1 * (y % x)`

Günlük keşif 2026-12-09-genis-mod2'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0137
name: LemmaTree.Nat.min_mod_eq_min_one_mul_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, min]
---
-/

namespace LemmaTree.Nat

/-- Kalanın min'i, 0/1 çarpanıyla: `min x (y % x) = min x 1 * (y % x)` -/
theorem min_mod_eq_min_one_mul_mod (x y : Nat) :
    min x (y % x) = min x 1 * (y % x) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  · rw [min_eq_right (Nat.mod_lt y hx).le, min_eq_right hx, one_mul]

end LemmaTree.Nat
