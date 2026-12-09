/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0170 · ebob(x, 2) = ebob(2, x·ebob(x, y))

`Nat.gcd x 2 = Nat.gcd 2 (x * Nat.gcd x y)`

Keşif oturumu 2026-12-09-s-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0170
name: LemmaTree.Nat.gcd_two_eq_gcd_two_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [parite, ebob]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, 2) = ebob(2, x·ebob(x, y)): `Nat.gcd x 2 = Nat.gcd 2 (x * Nat.gcd x y)` -/
theorem gcd_two_eq_gcd_two_mul_gcd (x y : Nat) :
    Nat.gcd x 2 = Nat.gcd 2 (x * Nat.gcd x y) := by
  rcases Nat.even_or_odd x with he | ho
  · have h2 : 2 ∣ x := even_iff_two_dvd.1 he
    rw [Nat.gcd_eq_right h2, Nat.gcd_eq_left (Dvd.dvd.mul_right h2 _)]
  · have hg : Odd (Nat.gcd x y) := Odd.of_dvd_nat ho (Nat.gcd_dvd_left x y)
    rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.symm ((Nat.coprime_two_left).2 ho)),
        Nat.Coprime.gcd_eq_one ((Nat.coprime_two_left).2 (ho.mul hg))]

end LemmaTree.Nat
