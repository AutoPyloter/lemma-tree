/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0188 · ebob(x, 2) = ebob(x, minFac(x+2))

`Nat.gcd x 2 = Nat.gcd x (Nat.minFac (x + 2))`

Keşif oturumu 2026-12-09-p-f'de (asal işlemler) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0188
name: LemmaTree.Nat.gcd_two_eq_gcd_minFac_add_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, 2) = ebob(x, minFac(x+2)): `Nat.gcd x 2 = Nat.gcd x (Nat.minFac (x + 2))` -/
theorem gcd_two_eq_gcd_minFac_add_two (x : Nat) :
    Nat.gcd x 2 = Nat.gcd x (Nat.minFac (x + 2)) := by
  rcases Nat.even_or_odd x with he | ho
  · have h2 : 2 ∣ x + 2 := Dvd.dvd.add (even_iff_two_dvd.1 he) (dvd_refl 2)
    rw [(Nat.minFac_eq_two_iff _).2 h2]
  · have hq := Nat.minFac_prime (show x + 2 ≠ 1 by omega)
    have hn : ¬ Nat.minFac (x + 2) ∣ x := by
      intro hx
      have h2 : Nat.minFac (x + 2) ∣ 2 := (Nat.dvd_add_right hx).1 (Nat.minFac_dvd _)
      have : Nat.minFac (x + 2) = 2 := (Nat.le_of_dvd (by norm_num) h2).antisymm hq.two_le
      rw [this] at hx; exact (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 hx)
    rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.symm ((Nat.coprime_two_left).2 ho)),
        Nat.Coprime.gcd_eq_one ((Nat.Prime.coprime_iff_not_dvd hq).2 hn).symm]

end LemmaTree.Nat
