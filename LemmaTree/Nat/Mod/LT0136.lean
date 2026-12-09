/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0136 · Kalan böleninden küçüktür (karelerle)

`min x (y % x) = min (x * x) (y % x)`

Günlük keşif 2026-12-09-genis-mod2'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0136
name: LemmaTree.Nat.min_mod_eq_min_mul_self_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, min]
---
-/

namespace LemmaTree.Nat

/-- Kalan böleninden küçüktür (karelerle): `min x (y % x) = min (x * x) (y % x)` -/
theorem min_mod_eq_min_mul_self_mod (x y : Nat) :
    min x (y % x) = min (x * x) (y % x) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  · have h := Nat.mod_lt y hx
    rw [min_eq_right h.le, min_eq_right (by nlinarith)]

end LemmaTree.Nat
