/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0189 · x ile x+2'nin en küçük asal çarpanları (ikiz asal yapısı)

`Nat.gcd x 2 = Nat.gcd (Nat.minFac x) (Nat.minFac (x + 2))`

Keşif oturumu 2026-12-09-p-f'de (asal işlemler) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0189
name: LemmaTree.Nat.gcd_two_eq_gcd_minFac_minFac_add_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- x ile x+2'nin en küçük asal çarpanları (ikiz asal yapısı): `Nat.gcd x 2 = Nat.gcd (Nat.minFac x) (Nat.minFac (x + 2))` -/
theorem gcd_two_eq_gcd_minFac_minFac_add_two (x : Nat) :
    Nat.gcd x 2 = Nat.gcd (Nat.minFac x) (Nat.minFac (x + 2)) := by
  rcases Nat.even_or_odd x with he | ho
  · have h1 : 2 ∣ x := even_iff_two_dvd.1 he
    have h2 : 2 ∣ x + 2 := Dvd.dvd.add h1 (dvd_refl 2)
    rw [(Nat.minFac_eq_two_iff _).2 h1, (Nat.minFac_eq_two_iff _).2 h2, Nat.gcd_eq_right h1, Nat.gcd_self]
  · rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.symm ((Nat.coprime_two_left).2 ho))]
    rcases eq_or_ne x 1 with rfl | hx1
    · simp
    have hp := Nat.minFac_prime hx1
    have hq := Nat.minFac_prime (show x + 2 ≠ 1 by omega)
    symm
    apply (Nat.coprime_primes hp hq).2
    intro e
    have h1 : Nat.minFac x ∣ x + 2 := e ▸ Nat.minFac_dvd (x + 2)
    have h2 : Nat.minFac x ∣ 2 := (Nat.dvd_add_right (Nat.minFac_dvd x)).1 h1
    have h3 : Nat.minFac x = 2 := (Nat.le_of_dvd (by norm_num) h2).antisymm hp.two_le
    have h4 : 2 ∣ x := h3 ▸ Nat.minFac_dvd x
    exact (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 h4)

end LemmaTree.Nat
