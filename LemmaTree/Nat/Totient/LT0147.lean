/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0147 · φ(x) − y = φ(max x y) − y

`Nat.totient x - y = Nat.totient (max x y) - y`

Günlük keşif 2026-12-09-phi-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0147
name: LemmaTree.Nat.totient_tsub_eq_totient_max_tsub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, max, tsub]
---
-/

namespace LemmaTree.Nat

/-- φ(x) − y = φ(max x y) − y: `Nat.totient x - y = Nat.totient (max x y) - y` -/
theorem totient_tsub_eq_totient_max_tsub (x y : Nat) :
    Nat.totient x - y = Nat.totient (max x y) - y := by
  rcases le_total x y with h | h
  · rw [max_eq_right h]
    have := Nat.totient_le x; have := Nat.totient_le y; omega
  · rw [max_eq_left h]

end LemmaTree.Nat
