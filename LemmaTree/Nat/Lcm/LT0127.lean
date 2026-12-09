/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0127 · EBOB, min'in böleni

`min x y = Nat.lcm (min x y) (Nat.gcd x y)`

Günlük keşif (2026-12-09-genis-lcm) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0127
name: LemmaTree.Nat.min_eq_lcm_min_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, ebob, min]
---
-/

namespace LemmaTree.Nat

/-- EBOB, min'in böleni: `min x y = Nat.lcm (min x y) (Nat.gcd x y)` -/
theorem min_eq_lcm_min_gcd (x y : Nat) :
    min x y = Nat.lcm (min x y) (Nat.gcd x y) := by
  rcases min_choice x y with h | h <;> rw [h]
  · exact (Nat.lcm_eq_left (Nat.gcd_dvd_left x y)).symm
  · exact (Nat.lcm_eq_left (Nat.gcd_dvd_right x y)).symm

end LemmaTree.Nat
