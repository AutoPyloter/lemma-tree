/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0126 · Min, EKOK'un böleni

`min x y = Nat.gcd (min x y) (Nat.lcm x y)`

Günlük keşif (2026-12-09-genis-lcm) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0126
name: LemmaTree.Nat.min_eq_gcd_min_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, ebob, min]
---
-/

namespace LemmaTree.Nat

/-- Min, EKOK'un böleni: `min x y = Nat.gcd (min x y) (Nat.lcm x y)` -/
theorem min_eq_gcd_min_lcm (x y : Nat) :
    min x y = Nat.gcd (min x y) (Nat.lcm x y) := by
  rcases min_choice x y with h | h <;> rw [h]
  · exact (Nat.gcd_eq_left (Nat.dvd_lcm_left x y)).symm
  · exact (Nat.gcd_eq_left (Nat.dvd_lcm_right x y)).symm

end LemmaTree.Nat
