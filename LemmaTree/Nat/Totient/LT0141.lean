/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0141 · φ(x), φ(ekok x y)'yi böler

`Nat.totient (Nat.lcm x y) = Nat.lcm (Nat.totient x) (Nat.totient (Nat.lcm x y))`

Günlük keşif 2026-12-09-phi-b'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0141
name: LemmaTree.Nat.totient_lcm_eq_lcm_totient
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, ekok]
---
-/

namespace LemmaTree.Nat

/-- φ(x), φ(ekok x y)'yi böler: `Nat.totient (Nat.lcm x y) = Nat.lcm (Nat.totient x) (Nat.totient (Nat.lcm x y))` -/
theorem totient_lcm_eq_lcm_totient (x y : Nat) :
    Nat.totient (Nat.lcm x y) = Nat.lcm (Nat.totient x) (Nat.totient (Nat.lcm x y)) := by
  exact (Nat.lcm_eq_right (Nat.totient_dvd_of_dvd (Nat.dvd_lcm_left x y))).symm

end LemmaTree.Nat
