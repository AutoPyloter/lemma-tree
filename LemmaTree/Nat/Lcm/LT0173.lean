/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0173 · x mod y, ekok(y, z)'ye göre değişmez

`x % y = (x % y) % Nat.lcm y z`

Keşif oturumu 2026-12-09-s-a'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0173
name: LemmaTree.Nat.mod_eq_mod_mod_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, mod]
---
-/

namespace LemmaTree.Nat

/-- x mod y, ekok(y, z)'ye göre değişmez: `x % y = (x % y) % Nat.lcm y z` -/
theorem mod_eq_mod_mod_lcm (x y z : Nat) :
    x % y = (x % y) % Nat.lcm y z := by
  rcases Nat.eq_zero_or_pos (Nat.lcm y z) with h | h
  · rw [h, Nat.mod_zero]
  · have hy : 0 < y := Nat.pos_of_ne_zero (fun e => by simp [e] at h)
    exact (Nat.mod_eq_of_lt (lt_of_lt_of_le (Nat.mod_lt x hy) (Nat.le_of_dvd h (Nat.dvd_lcm_left y z)))).symm

end LemmaTree.Nat
