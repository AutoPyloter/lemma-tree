/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0149 · φ(2x) = φ(x · ebob(x, 2))

`Nat.totient (x * 2) = Nat.totient (x * Nat.gcd x 2)`

Günlük keşif 2026-12-09-phi-f'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0149
name: LemmaTree.Nat.totient_mul_two_eq_totient_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, ebob, parite]
---
-/

namespace LemmaTree.Nat

/-- φ(2x) = φ(x · ebob(x, 2)): `Nat.totient (x * 2) = Nat.totient (x * Nat.gcd x 2)` -/
theorem totient_mul_two_eq_totient_mul_gcd (x : Nat) :
    Nat.totient (x * 2) = Nat.totient (x * Nat.gcd x 2) := by
  rcases Nat.even_or_odd x with ⟨k, hk⟩ | hodd
  · have : Nat.gcd x 2 = 2 := Nat.gcd_eq_right ⟨k, by omega⟩
    rw [this]
  · have hc : Nat.Coprime x 2 := Nat.Coprime.symm ((Nat.coprime_two_left).2 hodd)
    rw [hc.gcd_eq_one, mul_one, Nat.totient_mul hc, Nat.totient_two, mul_one]

end LemmaTree.Nat
