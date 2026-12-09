/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0128 · φ(x), φ(xy)'yi böler

`Nat.totient x = Nat.gcd (Nat.totient x) (Nat.totient (x * y))`

Günlük keşif (2026-12-09-genis-phi) 100 bin girdilik sayısal testten geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0128
name: LemmaTree.Nat.totient_eq_gcd_totient_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, ebob]
---
-/

namespace LemmaTree.Nat

/-- φ(x), φ(xy)'yi böler: `Nat.totient x = Nat.gcd (Nat.totient x) (Nat.totient (x * y))` -/
theorem totient_eq_gcd_totient_mul (x y : Nat) :
    Nat.totient x = Nat.gcd (Nat.totient x) (Nat.totient (x * y)) := by
  exact (Nat.gcd_eq_left (Nat.totient_dvd_of_dvd (Dvd.intro y rfl))).symm

end LemmaTree.Nat
