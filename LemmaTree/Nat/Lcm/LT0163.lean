/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0163 · min(x, ekok) = ekok(x, min(y, ebob))

`min x (Nat.lcm x y) = Nat.lcm x (min y (Nat.gcd x y))`

Günlük keşif 2026-12-09-genis-lcm'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0163
name: LemmaTree.Nat.min_lcm_eq_lcm_min_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, ebob, min]
---
-/

namespace LemmaTree.Nat

/-- min(x, ekok) = ekok(x, min(y, ebob)): `min x (Nat.lcm x y) = Nat.lcm x (min y (Nat.gcd x y))` -/
theorem min_lcm_eq_lcm_min_gcd (x y : Nat) :
    min x (Nat.lcm x y) = Nat.lcm x (min y (Nat.gcd x y)) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  rw [min_eq_left (Nat.le_of_dvd (Nat.lcm_pos hx hy) (Nat.dvd_lcm_left x y)),
      min_eq_right (Nat.le_of_dvd hy (Nat.gcd_dvd_right x y)),
      Nat.lcm_eq_left (Nat.gcd_dvd_left x y)]

end LemmaTree.Nat
