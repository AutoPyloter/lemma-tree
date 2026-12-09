/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Prime.LT0180

/-!
# LT-0181 · minFac(x) = minFac(x · ebob(x, y))

`Nat.minFac x = Nat.minFac (x * Nat.gcd x y)`

GitHub keşif oturumu 2026-12-09-8'de (işlemler: minFac, ebob, ×) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0181
name: LemmaTree.Nat.minFac_eq_minFac_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- minFac(x) = minFac(x · ebob(x, y)): `Nat.minFac x = Nat.minFac (x * Nat.gcd x y)` -/
theorem minFac_eq_minFac_mul_gcd (x y : Nat) :
    Nat.minFac x = Nat.minFac (x * Nat.gcd x y) := by
  exact LemmaTree.Nat.minFac_eq_minFac_mul_of_dvd x _ (Nat.gcd_dvd_left x y)

end LemmaTree.Nat
