/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Totient.LT0140

/-!
# LT-0144 · φ(1 + min x 2) = min 2 φ(x+1)

`Nat.totient (1 + min x 2) = min 2 (Nat.totient (x + 1))`

Günlük keşif 2026-12-09-phi-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0144
name: LemmaTree.Nat.totient_one_add_min_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(1 + min x 2) = min 2 φ(x+1): `Nat.totient (1 + min x 2) = min 2 (Nat.totient (x + 1))` -/
theorem totient_one_add_min_two (x : Nat) :
    Nat.totient (1 + min x 2) = min 2 (Nat.totient (x + 1)) := by
  rcases Nat.lt_or_ge x 2 with h | h
  · interval_cases x <;> simp [Nat.totient_two]
  · rw [min_eq_right h, min_eq_left (LemmaTree.Nat.two_le_totient (x + 1) (by omega))]
    decide

end LemmaTree.Nat
