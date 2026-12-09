/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0150 · φ(min x xy) = min φ(x) φ(xy)

`Nat.totient (min x (x * y)) = min (Nat.totient x) (Nat.totient (x * y))`

Günlük keşif 2026-12-09-phi-e'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0150
name: LemmaTree.Nat.totient_min_mul_eq_min_totient
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, min]
---
-/

namespace LemmaTree.Nat

/-- φ(min x xy) = min φ(x) φ(xy): `Nat.totient (min x (x * y)) = min (Nat.totient x) (Nat.totient (x * y))` -/
theorem totient_min_mul_eq_min_totient (x y : Nat) :
    Nat.totient (min x (x * y)) = min (Nat.totient x) (Nat.totient (x * y)) := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  · rcases Nat.eq_zero_or_pos x with rfl | hx
    · simp
    · rw [min_eq_left (Nat.le_mul_of_pos_right x hy)]
      rw [min_eq_left (Nat.le_of_dvd (Nat.totient_pos.2 (Nat.mul_pos hx hy)) (Nat.totient_dvd_of_dvd (Dvd.intro y rfl)))]

end LemmaTree.Nat
