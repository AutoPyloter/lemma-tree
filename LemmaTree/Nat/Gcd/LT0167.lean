/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0167 · ebob(x, y) = ebob(x, y mod xz)

`Nat.gcd x y = Nat.gcd x (y % (x * z))`

Keşif oturumu 2026-12-09-s-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0167
name: LemmaTree.Nat.gcd_eq_gcd_mod_mul
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, y) = ebob(x, y mod xz): `Nat.gcd x y = Nat.gcd x (y % (x * z))` -/
theorem gcd_eq_gcd_mod_mul (x y z : Nat) :
    Nat.gcd x y = Nat.gcd x (y % (x * z)) := by
  conv_lhs => rw [← Nat.mod_add_div y (x * z)]
  rw [show y % (x * z) + x * z * (y / (x * z)) = y % (x * z) + x * (z * (y / (x * z))) by ring]
  exact Nat.gcd_add_mul_left_right _ _ _

end LemmaTree.Nat
