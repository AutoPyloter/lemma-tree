/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0172 · x mod y = (x mod ekok(y, z)) mod y

`x % y = (x % Nat.lcm y z) % y`

Keşif oturumu 2026-12-09-s-a'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0172
name: LemmaTree.Nat.mod_eq_mod_lcm_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ekok, mod]
---
-/

namespace LemmaTree.Nat

/-- x mod y = (x mod ekok(y, z)) mod y: `x % y = (x % Nat.lcm y z) % y` -/
theorem mod_eq_mod_lcm_mod (x y z : Nat) :
    x % y = (x % Nat.lcm y z) % y := by
  exact (Nat.mod_mod_of_dvd x (Nat.dvd_lcm_left y z)).symm

end LemmaTree.Nat
