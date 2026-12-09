/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0131 · Kalanın kalanı, ilk bölene göre değişmez

`(x % y) % z = ((x % y) % z) % y`

Günlük keşif (2026-12-09-genis-mod) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0131
name: LemmaTree.Nat.mod_mod_mod_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod]
---
-/

namespace LemmaTree.Nat

/-- Kalanın kalanı, ilk bölene göre değişmez: `(x % y) % z = ((x % y) % z) % y` -/
theorem mod_mod_mod_self (x y z : Nat) :
    (x % y) % z = ((x % y) % z) % y := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  · exact (Nat.mod_eq_of_lt (lt_of_le_of_lt (Nat.mod_le _ _) (Nat.mod_lt x hy))).symm

end LemmaTree.Nat
