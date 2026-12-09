/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0162 · EKOK'ta min yerine EBOB

`Nat.lcm x (min x y) = Nat.lcm x (Nat.gcd y (min x y))`

Günlük keşif 2026-12-09-genis-lcm'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0162
name: LemmaTree.Nat.lcm_min_eq_lcm_gcd_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, ebob, min]
---
-/

namespace LemmaTree.Nat

/-- EKOK'ta min yerine EBOB: `Nat.lcm x (min x y) = Nat.lcm x (Nat.gcd y (min x y))` -/
theorem lcm_min_eq_lcm_gcd_min (x y : Nat) :
    Nat.lcm x (min x y) = Nat.lcm x (Nat.gcd y (min x y)) := by
  rcases min_choice x y with h | h <;> rw [h]
  · rw [Nat.lcm_self, Nat.lcm_eq_left (Nat.gcd_dvd_right y x)]
  · rw [Nat.gcd_self]

end LemmaTree.Nat
