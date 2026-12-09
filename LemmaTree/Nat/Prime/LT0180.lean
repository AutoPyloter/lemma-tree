/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0180 · Böleniyle çarpmak en küçük asal çarpanı değiştirmez

`Nat.minFac x = Nat.minFac (x * d)`

Asal varsayımlarının (minFac(x) = minFac(x·ebob(x,y)) vb.) ortak çekirdeği olarak yazılan yardımcı lemma: x'in bir böleniyle çarpmak yeni asal çarpan getirmez. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0180
name: LemmaTree.Nat.minFac_eq_minFac_mul_of_dvd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, bolunebilirlik]
---
-/

namespace LemmaTree.Nat

/-- Böleniyle çarpmak en küçük asal çarpanı değiştirmez: `Nat.minFac x = Nat.minFac (x * d)` -/
theorem minFac_eq_minFac_mul_of_dvd (x d : Nat) (h : d ∣ x) :
    Nat.minFac x = Nat.minFac (x * d) := by
  rcases Nat.lt_or_ge x 2 with hx | hx
  · interval_cases x
    · simp
    · have : d = 1 := Nat.dvd_one.1 h
      subst this; simp
  · have hd : 0 < d := Nat.pos_of_dvd_of_pos h (by omega)
    have hxd : x * d ≠ 1 := by nlinarith
    apply le_antisymm
    · have hp := Nat.minFac_prime hxd
      apply Nat.minFac_le_of_dvd hp.two_le
      rcases (Nat.Prime.dvd_mul hp).1 (Nat.minFac_dvd _) with h1 | h1
      · exact h1
      · exact h1.trans h
    · have hp := Nat.minFac_prime (show x ≠ 1 by omega)
      exact Nat.minFac_le_of_dvd hp.two_le (Dvd.dvd.mul_right (Nat.minFac_dvd x) _)

end LemmaTree.Nat
