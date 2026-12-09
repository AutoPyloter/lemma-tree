/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0145 · φ(φ(x)) ≤ x + y

`Nat.totient (Nat.totient x) = min (Nat.totient (Nat.totient x)) (x + y)`

Günlük keşif 2026-12-09-phi-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0145
name: LemmaTree.Nat.totient_totient_eq_min_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(φ(x)) ≤ x + y: `Nat.totient (Nat.totient x) = min (Nat.totient (Nat.totient x)) (x + y)` -/
theorem totient_totient_eq_min_add (x y : Nat) :
    Nat.totient (Nat.totient x) = min (Nat.totient (Nat.totient x)) (x + y) := by
  have := (Nat.totient_le (Nat.totient x)).trans (Nat.totient_le x)
  rw [min_eq_left (by omega)]

end LemmaTree.Nat
