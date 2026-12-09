/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0161 · EBOB'da min yerine EKOK

`Nat.gcd x (min x y) = Nat.gcd x (Nat.lcm y (min x y))`

Günlük keşif 2026-12-09-genis-lcm'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0161
name: LemmaTree.Nat.gcd_min_eq_gcd_lcm_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, ebob, min]
---
-/

namespace LemmaTree.Nat

/-- EBOB'da min yerine EKOK: `Nat.gcd x (min x y) = Nat.gcd x (Nat.lcm y (min x y))` -/
theorem gcd_min_eq_gcd_lcm_min (x y : Nat) :
    Nat.gcd x (min x y) = Nat.gcd x (Nat.lcm y (min x y)) := by
  rcases min_choice x y with h | h <;> rw [h]
  · rw [Nat.gcd_self, Nat.gcd_eq_left (Nat.dvd_lcm_right y x)]
  · rw [Nat.lcm_self]

end LemmaTree.Nat
