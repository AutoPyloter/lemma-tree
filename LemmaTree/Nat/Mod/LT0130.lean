/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0130 · Mod'da y kaydırması (y = 0 dahil)

`x % max y 1 = (x + y) % max y 1`

Günlük keşif (2026-12-09-genis-mod) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0130
name: LemmaTree.Nat.mod_max_one_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, max]
---
-/

namespace LemmaTree.Nat

/-- Mod'da y kaydırması (y = 0 dahil): `x % max y 1 = (x + y) % max y 1` -/
theorem mod_max_one_add (x y : Nat) :
    x % max y 1 = (x + y) % max y 1 := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  · rw [max_eq_left hy, Nat.add_mod_right]

end LemmaTree.Nat
