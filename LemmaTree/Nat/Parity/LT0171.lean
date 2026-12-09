/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0171 · xy'nin paritesi, y yerine ebob(y, 2) ile

`(x * y) % 2 = (x * Nat.gcd y 2) % 2`

Keşif oturumu 2026-12-09-s-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0171
name: LemmaTree.Nat.mul_mod_two_eq_mul_gcd_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [parite, ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- xy'nin paritesi, y yerine ebob(y, 2) ile: `(x * y) % 2 = (x * Nat.gcd y 2) % 2` -/
theorem mul_mod_two_eq_mul_gcd_two (x y : Nat) :
    (x * y) % 2 = (x * Nat.gcd y 2) % 2 := by
  have h : Nat.gcd y 2 % 2 = y % 2 := by
    rcases Nat.even_or_odd y with he | ho
    · rw [Nat.gcd_eq_right (even_iff_two_dvd.1 he)]; simp [Nat.even_iff.1 he]
    · rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.symm ((Nat.coprime_two_left).2 ho)), Nat.odd_iff.1 ho]
  rw [Nat.mul_mod, Nat.mul_mod x (Nat.gcd y 2), h]

end LemmaTree.Nat
