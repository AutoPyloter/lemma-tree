/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0134 · 0 ya da 1'e göre kalanda çarpım

`x * (y % min z 1) = (x * y) % min z 1`

Günlük keşif 2026-12-09-genis-mod2'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0134
name: LemmaTree.Nat.mul_mod_min_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, min]
---
-/

namespace LemmaTree.Nat

/-- 0 ya da 1'e göre kalanda çarpım: `x * (y % min z 1) = (x * y) % min z 1` -/
theorem mul_mod_min_one (x y z : Nat) :
    x * (y % min z 1) = (x * y) % min z 1 := by
  rcases Nat.eq_zero_or_pos z with rfl | hz
  · rw [min_eq_left (Nat.zero_le 1)]; simp
  · rw [min_eq_right (show 1 ≤ z from hz), Nat.mod_one, Nat.mod_one, Nat.mul_zero]

end LemmaTree.Nat
