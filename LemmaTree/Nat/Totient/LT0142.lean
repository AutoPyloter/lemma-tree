/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0142 · φ(x+1) ≤ x, min ile

`Nat.totient (x + min x 1) = min x (Nat.totient (x + 1))`

Günlük keşif 2026-12-09-phi-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0142
name: LemmaTree.Nat.totient_add_min_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(x+1) ≤ x, min ile: `Nat.totient (x + min x 1) = min x (Nat.totient (x + 1))` -/
theorem totient_add_min_one (x : Nat) :
    Nat.totient (x + min x 1) = min x (Nat.totient (x + 1)) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  · rw [min_eq_right (show 1 ≤ x from hx), min_eq_right]
    have := Nat.totient_lt (x + 1) (by omega)
    omega

end LemmaTree.Nat
