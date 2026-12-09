/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0187 · ebob(x, minFac y) = ebob(minFac y, x + y)

`Nat.gcd x (Nat.minFac y) = Nat.gcd (Nat.minFac y) (x + y)`

Keşif oturumu 2026-12-09-p-f'de (asal işlemler) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0187
name: LemmaTree.Nat.gcd_minFac_eq_gcd_minFac_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, minFac y) = ebob(minFac y, x + y): `Nat.gcd x (Nat.minFac y) = Nat.gcd (Nat.minFac y) (x + y)` -/
theorem gcd_minFac_eq_gcd_minFac_add (x y : Nat) :
    Nat.gcd x (Nat.minFac y) = Nat.gcd (Nat.minFac y) (x + y) := by
  rcases eq_or_ne y 1 with rfl | h
  · simp
  · have hq := Nat.minFac_prime h
    have hd := Nat.minFac_dvd y
    by_cases hx : Nat.minFac y ∣ x
    · rw [Nat.gcd_eq_right hx, Nat.gcd_eq_left ((Nat.dvd_add_left hd).2 hx)]
    · have hxy : ¬ Nat.minFac y ∣ x + y := fun e => hx ((Nat.dvd_add_left hd).1 e)
      rw [Nat.Coprime.gcd_eq_one ((Nat.Prime.coprime_iff_not_dvd hq).2 hx).symm,
          Nat.Coprime.gcd_eq_one ((Nat.Prime.coprime_iff_not_dvd hq).2 hxy)]

end LemmaTree.Nat
