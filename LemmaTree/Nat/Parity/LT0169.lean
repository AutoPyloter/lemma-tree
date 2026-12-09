/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0169 · ebob(x², 4) yalnızca x'in paritesine bağlı

`Nat.gcd (x * x) (2 * 2) = Nat.gcd (x % 2) (2 * 2)`

Keşif oturumu 2026-12-09-s-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0169
name: LemmaTree.Nat.gcd_sq_four_eq_gcd_mod_two
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [parite, ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- ebob(x², 4) yalnızca x'in paritesine bağlı: `Nat.gcd (x * x) (2 * 2) = Nat.gcd (x % 2) (2 * 2)` -/
theorem gcd_sq_four_eq_gcd_mod_two (x : Nat) :
    Nat.gcd (x * x) (2 * 2) = Nat.gcd (x % 2) (2 * 2) := by
  rcases Nat.even_or_odd x with he | ho
  · obtain ⟨k, rfl⟩ := he
    rw [show (k + k) * (k + k) = (2 * 2) * (k * k) by ring, Nat.gcd_eq_right (Dvd.intro _ rfl),
        show (k + k) % 2 = 0 by omega, Nat.gcd_zero_left]
  · have hc : Nat.Coprime (x * x) 2 := Nat.Coprime.symm ((Nat.coprime_two_left).2 (ho.mul ho))
    rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.mul_right hc hc), Nat.odd_iff.1 ho, Nat.gcd_one_left]

end LemmaTree.Nat
