/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0146 · max(φx, x−1) = max(φφx, x−1)

`max (Nat.totient x) (x - 1) = max (Nat.totient (Nat.totient x)) (x - 1)`

Günlük keşif 2026-12-09-phi-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0146
name: LemmaTree.Nat.max_totient_sub_one
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, max, tsub]
---
-/

namespace LemmaTree.Nat

/-- max(φx, x−1) = max(φφx, x−1): `max (Nat.totient x) (x - 1) = max (Nat.totient (Nat.totient x)) (x - 1)` -/
theorem max_totient_sub_one (x : Nat) :
    max (Nat.totient x) (x - 1) = max (Nat.totient (Nat.totient x)) (x - 1) := by
  rcases Nat.lt_or_ge x 2 with h | h
  · interval_cases x <;> simp
  · have h1 := Nat.totient_lt x (by omega)
    have h2 := Nat.totient_le (Nat.totient x)
    rw [max_eq_right (by omega), max_eq_right (by omega)]

end LemmaTree.Nat
