/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0186 · Toplamın asal çarpanı: x'i böler ⇔ y'yi böler

`Nat.gcd x (Nat.minFac (x + y)) = Nat.gcd y (Nat.minFac (x + y))`

Keşif oturumu 2026-12-09-p-f'de (asal işlemler) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0186
name: LemmaTree.Nat.gcd_minFac_add_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- Toplamın asal çarpanı: x'i böler ⇔ y'yi böler: `Nat.gcd x (Nat.minFac (x + y)) = Nat.gcd y (Nat.minFac (x + y))` -/
theorem gcd_minFac_add_symm (x y : Nat) :
    Nat.gcd x (Nat.minFac (x + y)) = Nat.gcd y (Nat.minFac (x + y)) := by
  rcases eq_or_ne (x + y) 1 with h | h
  · rw [h, Nat.minFac_one, Nat.gcd_one_right, Nat.gcd_one_right]
  · have hq := Nat.minFac_prime h
    have hd := Nat.minFac_dvd (x + y)
    by_cases hx : Nat.minFac (x + y) ∣ x
    · have hy : Nat.minFac (x + y) ∣ y := (Nat.dvd_add_right hx).1 hd
      rw [Nat.gcd_eq_right hx, Nat.gcd_eq_right hy]
    · have hy : ¬ Nat.minFac (x + y) ∣ y := fun hy => hx ((Nat.dvd_add_left hy).1 hd)
      rw [Nat.Coprime.gcd_eq_one ((Nat.Prime.coprime_iff_not_dvd hq).2 hx).symm,
          Nat.Coprime.gcd_eq_one ((Nat.Prime.coprime_iff_not_dvd hq).2 hy).symm]

end LemmaTree.Nat
