/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0185 · minFac(x·y) = minFac(x · minFac y)

`Nat.minFac (x * y) = Nat.minFac (x * Nat.minFac y)`

GitHub keşif oturumu 2026-12-09-8'de (işlemler: minFac, ebob, ×) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0185
name: LemmaTree.Nat.minFac_mul_eq_minFac_mul_minFac
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac]
---
-/

namespace LemmaTree.Nat

/-- minFac(x·y) = minFac(x · minFac y): `Nat.minFac (x * y) = Nat.minFac (x * Nat.minFac y)` -/
theorem minFac_mul_eq_minFac_mul_minFac (x y : Nat) :
    Nat.minFac (x * y) = Nat.minFac (x * Nat.minFac y) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  rcases Nat.eq_zero_or_pos y with rfl | hy0
  · simp only [mul_zero, Nat.minFac_zero]
    have h2 : x * 2 ≠ 1 := by omega
    exact le_antisymm (Nat.minFac_prime h2).two_le (Nat.minFac_le_of_dvd le_rfl (Dvd.intro_left x rfl))
  rcases eq_or_ne y 1 with rfl | hy1
  · simp
  have hq := Nat.minFac_prime hy1
  have hq2 := hq.two_le
  have hqy := Nat.minFac_le hy0
  have hxq : x * Nat.minFac y ≠ 1 := by nlinarith
  have hxy : x * y ≠ 1 := by nlinarith
  apply le_antisymm
  · have hp := Nat.minFac_prime hxq
    apply Nat.minFac_le_of_dvd hp.two_le
    rcases (Nat.Prime.dvd_mul hp).1 (Nat.minFac_dvd _) with h | h
    · exact Dvd.dvd.mul_right h y
    · exact Dvd.dvd.mul_left (h.trans (Nat.minFac_dvd y)) x
  · have hp := Nat.minFac_prime hxy
    rcases (Nat.Prime.dvd_mul hp).1 (Nat.minFac_dvd _) with h | h
    · exact Nat.minFac_le_of_dvd hp.two_le (Dvd.dvd.mul_right h _)
    · exact (Nat.minFac_le_of_dvd hq2 (Dvd.intro_left x rfl)).trans (Nat.minFac_le_of_dvd hp.two_le h)

end LemmaTree.Nat
