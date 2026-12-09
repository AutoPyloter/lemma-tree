/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0155 · x ve y, farklarına göre aynı kalanı verir

`x - (x % (x - y)) = x - (y % (x - y))`

Günlük keşif 2026-12-09-mod-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0155
name: LemmaTree.Nat.tsub_mod_tsub_eq_tsub_mod_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, tsub]
---
-/

namespace LemmaTree.Nat

/-- x ve y, farklarına göre aynı kalanı verir: `x - (x % (x - y)) = x - (y % (x - y))` -/
theorem tsub_mod_tsub_eq_tsub_mod_tsub (x y : Nat) :
    x - (x % (x - y)) = x - (y % (x - y)) := by
  rcases Nat.lt_or_ge y x with h | h
  · have key : (y + (x - y)) % (x - y) = y % (x - y) := Nat.add_mod_right y (x - y)
    rw [show y + (x - y) = x by omega] at key
    rw [key]
  · rw [show x - y = 0 by omega]; simp; omega

end LemmaTree.Nat
