/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0184 · ebob(x, y) ile ebob(x, y²) aynı en küçük asal çarpana sahip

`Nat.minFac (Nat.gcd x y) = Nat.minFac (Nat.gcd x (y * y))`

GitHub keşif oturumu 2026-12-09-8'de (işlemler: minFac, ebob, ×) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0184
name: LemmaTree.Nat.minFac_gcd_eq_minFac_gcd_sq
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, y) ile ebob(x, y²) aynı en küçük asal çarpana sahip: `Nat.minFac (Nat.gcd x y) = Nat.minFac (Nat.gcd x (y * y))` -/
theorem minFac_gcd_eq_minFac_gcd_sq (x y : Nat) :
    Nat.minFac (Nat.gcd x y) = Nat.minFac (Nat.gcd x (y * y)) := by
  have h12 : Nat.gcd x y ∣ Nat.gcd x (y * y) := Nat.gcd_dvd_gcd_mul_right_right x y y
  rcases Nat.lt_or_ge (Nat.gcd x y) 2 with h | h
  · interval_cases hg : Nat.gcd x y
    · obtain ⟨rfl, rfl⟩ := Nat.gcd_eq_zero_iff.1 hg
      simp
    · have hc : Nat.Coprime x (y * y) := Nat.Coprime.mul_right hg hg
      rw [hc.gcd_eq_one]
  · have hg2 : Nat.gcd x (y * y) ≠ 1 := by
      intro e; rw [e] at h12; have := Nat.le_of_dvd one_pos h12; omega
    apply le_antisymm
    · have hp := Nat.minFac_prime hg2
      have hx : Nat.minFac (Nat.gcd x (y * y)) ∣ x := (Nat.minFac_dvd _).trans (Nat.gcd_dvd_left _ _)
      have hyy : Nat.minFac (Nat.gcd x (y * y)) ∣ y * y := (Nat.minFac_dvd _).trans (Nat.gcd_dvd_right _ _)
      have hy : Nat.minFac (Nat.gcd x (y * y)) ∣ y := by
        rcases (Nat.Prime.dvd_mul hp).1 hyy with h | h <;> exact h
      exact Nat.minFac_le_of_dvd hp.two_le (Nat.dvd_gcd hx hy)
    · have hp := Nat.minFac_prime (show Nat.gcd x y ≠ 1 by omega)
      exact Nat.minFac_le_of_dvd hp.two_le ((Nat.minFac_dvd _).trans h12)

end LemmaTree.Nat
