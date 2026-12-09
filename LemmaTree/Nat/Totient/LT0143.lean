/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Totient.LT0140

/-!
# LT-0143 · φ(min x 3) = min 2 φ(x)

`Nat.totient (min x 3) = min 2 (Nat.totient x)`

Günlük keşif 2026-12-09-phi-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0143
name: LemmaTree.Nat.totient_min_three
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(min x 3) = min 2 φ(x): `Nat.totient (min x 3) = min 2 (Nat.totient x)` -/
theorem totient_min_three (x : Nat) :
    Nat.totient (min x 3) = min 2 (Nat.totient x) := by
  rcases Nat.lt_or_ge x 3 with h | h
  · interval_cases x <;> simp [Nat.totient_two] <;> decide
  · rw [min_eq_right h, min_eq_left (LemmaTree.Nat.two_le_totient x h)]
    decide

end LemmaTree.Nat
