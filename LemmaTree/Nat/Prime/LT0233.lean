/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Prime.LT0185
import LemmaTree.Nat.Prime.LT0194

/-!
# LT-0233 · x · minFac y ile EKOK aynı en küçük asal çarpana sahip

`Nat.minFac (x * Nat.minFac y) = Nat.minFac (Nat.lcm x y)`

LT-0185 ve LT-0194'ten türetildi: ikisi de `Nat.minFac (x * y)` ile başlar. Türetme motorunun eklediği LT-0203, LT-0205, LT-0207, LT-0219, LT-0222, LT-0227, LT-0230 ve LT-0232 bu lemmanın değişken yerine koyulmuş örnekleridir. Bakım turu 2026-12-14'te yapay zekâ yardımıyla yazıldı.

---
id: LT-0233
name: LemmaTree.Nat.minFac_mul_minFac_eq_minFac_lcm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-14
method: elle-turetim
mathlib: none
tags: [asal, minFac, ekok, turetim]
---
-/

namespace LemmaTree.Nat

/-- x · minFac y ile EKOK aynı en küçük asal çarpana sahip: `Nat.minFac (x * Nat.minFac y) = Nat.minFac (Nat.lcm x y)` -/
theorem minFac_mul_minFac_eq_minFac_lcm (x y : Nat) :
    Nat.minFac (x * Nat.minFac y) = Nat.minFac (Nat.lcm x y) := by
  exact (minFac_mul_eq_minFac_mul_minFac x y).symm.trans (minFac_mul_eq_minFac_lcm x y)

end LemmaTree.Nat
