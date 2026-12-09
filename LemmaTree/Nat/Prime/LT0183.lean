/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0183 · ebob(x, minFac y) ya 1'dir ya da asal

`Nat.gcd x (Nat.minFac y) = Nat.minFac (Nat.gcd x (Nat.minFac y))`

GitHub keşif oturumu 2026-12-09-8'de (işlemler: minFac, ebob, ×) 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0183
name: LemmaTree.Nat.gcd_minFac_eq_minFac_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [asal, minFac, ebob]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, minFac y) ya 1'dir ya da asal: `Nat.gcd x (Nat.minFac y) = Nat.minFac (Nat.gcd x (Nat.minFac y))` -/
theorem gcd_minFac_eq_minFac_gcd (x y : Nat) :
    Nat.gcd x (Nat.minFac y) = Nat.minFac (Nat.gcd x (Nat.minFac y)) := by
  rcases eq_or_ne y 1 with rfl | hy
  · simp
  · have hq := Nat.minFac_prime hy
    rcases Nat.coprime_or_dvd_of_prime hq x with hc | hd
    · rw [Nat.Coprime.gcd_eq_one hc.symm, Nat.minFac_one]
    · rw [Nat.gcd_eq_right hd, hq.minFac_eq]

end LemmaTree.Nat
