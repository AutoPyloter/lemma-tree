/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0129 · φ(x·ebob(x,y)) = φ(x)·ebob(x,y)

`Nat.totient (x * Nat.gcd x y) = Nat.totient x * Nat.gcd x y`

Günlük keşif (2026-12-09-genis-phi) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0129
name: LemmaTree.Nat.totient_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, ebob]
---
-/

namespace LemmaTree.Nat

/-- φ(x·ebob(x,y)) = φ(x)·ebob(x,y): `Nat.totient (x * Nat.gcd x y) = Nat.totient x * Nat.gcd x y` -/
theorem totient_mul_gcd (x y : Nat) :
    Nat.totient (x * Nat.gcd x y) = Nat.totient x * Nat.gcd x y := by
  rcases Nat.eq_zero_or_pos (Nat.gcd x y) with h | h
  · simp [h]
  · have key := Nat.totient_gcd_mul_totient_mul x (Nat.gcd x y)
    rw [Nat.gcd_eq_right (Nat.gcd_dvd_left x y)] at key
    have hp : 0 < Nat.totient (Nat.gcd x y) := Nat.totient_pos.2 h
    have : Nat.totient (Nat.gcd x y) * Nat.totient (x * Nat.gcd x y)
        = Nat.totient (Nat.gcd x y) * (Nat.totient x * Nat.gcd x y) := by
      rw [key]; ring
    exact Nat.eq_of_mul_eq_mul_left hp this

end LemmaTree.Nat
