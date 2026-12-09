/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0194 · Çarpım ile EKOK aynı en küçük asal çarpana sahip

`Nat.minFac (x * y) = Nat.minFac (Nat.lcm x y)`

Verime göre seçilen keşif oturumu (−, ×, ekok, minFac) buldu, 100 bin sayısal testi geçti; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0194
name: LemmaTree.Nat.minFac_mul_eq_minFac_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ekok]
---
-/

namespace LemmaTree.Nat

/-- Çarpım ile EKOK aynı en küçük asal çarpana sahip: `Nat.minFac (x * y) = Nat.minFac (Nat.lcm x y)` -/
theorem minFac_mul_eq_minFac_lcm (x y : Nat) :
    Nat.minFac (x * y) = Nat.minFac (Nat.lcm x y) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  by_cases h1 : x * y = 1
  · have hx1 : x = 1 := Nat.eq_one_of_mul_eq_one_right h1
    have hy1 : y = 1 := Nat.eq_one_of_mul_eq_one_left h1
    subst hx1; subst hy1; simp
  have hl : Nat.lcm x y ≠ 1 := by
    intro e
    have ex : x = 1 := Nat.dvd_one.1 (e ▸ Nat.dvd_lcm_left x y)
    have ey : y = 1 := Nat.dvd_one.1 (e ▸ Nat.dvd_lcm_right x y)
    subst ex; subst ey; simp at h1
  apply le_antisymm
  · have hp := Nat.minFac_prime hl
    exact Nat.minFac_le_of_dvd hp.two_le ((Nat.minFac_dvd _).trans (Nat.lcm_dvd (Dvd.intro y rfl) (Dvd.intro_left x rfl)))
  · have hp := Nat.minFac_prime h1
    apply Nat.minFac_le_of_dvd hp.two_le
    rcases (Nat.Prime.dvd_mul hp).1 (Nat.minFac_dvd _) with h | h
    · exact h.trans (Nat.dvd_lcm_left x y)
    · exact h.trans (Nat.dvd_lcm_right x y)

end LemmaTree.Nat
