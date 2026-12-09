/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Prime.LT0180

/-!
# LT-0182 · minFac(x) = minFac(x · ebob(y, minFac x))

`Nat.minFac x = Nat.minFac (x * Nat.gcd y (Nat.minFac x))`

GitHub keşif oturumu 2026-12-09-8'de (işlemler: minFac, ebob, ×) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0182
name: LemmaTree.Nat.minFac_eq_minFac_mul_gcd_minFac
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- minFac(x) = minFac(x · ebob(y, minFac x)): `Nat.minFac x = Nat.minFac (x * Nat.gcd y (Nat.minFac x))` -/
theorem minFac_eq_minFac_mul_gcd_minFac (x y : Nat) :
    Nat.minFac x = Nat.minFac (x * Nat.gcd y (Nat.minFac x)) := by
  exact LemmaTree.Nat.minFac_eq_minFac_mul_of_dvd x _ ((Nat.gcd_dvd_right y _).trans (Nat.minFac_dvd x))

end LemmaTree.Nat
