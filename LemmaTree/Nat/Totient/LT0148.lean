/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0148 · φ(max x (1 − y)) = max φ(x) (1 − y)

`Nat.totient (max x (1 - y)) = max (Nat.totient x) (1 - y)`

Günlük keşif 2026-12-09-phi-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0148
name: LemmaTree.Nat.totient_max_one_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, max, tsub]
---
-/

namespace LemmaTree.Nat

/-- φ(max x (1 − y)) = max φ(x) (1 − y): `Nat.totient (max x (1 - y)) = max (Nat.totient x) (1 - y)` -/
theorem totient_max_one_tsub (x y : Nat) :
    Nat.totient (max x (1 - y)) = max (Nat.totient x) (1 - y) := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · rcases Nat.eq_zero_or_pos x with rfl | hx
    · simp
    · rw [Nat.sub_zero, max_eq_left (show 1 ≤ x from hx), max_eq_left (Nat.totient_pos.2 hx)]
  · rw [show 1 - y = 0 by omega]; simp

end LemmaTree.Nat
