/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0166 · ebob(x, yz) = ebob(x, y·(z mod x))

`Nat.gcd x (y * z) = Nat.gcd x (y * (z % x))`

Keşif oturumu 2026-12-09-s-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0166
name: LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, yz) = ebob(x, y·(z mod x)): `Nat.gcd x (y * z) = Nat.gcd x (y * (z % x))` -/
theorem gcd_mul_eq_gcd_mul_mod (x y z : Nat) :
    Nat.gcd x (y * z) = Nat.gcd x (y * (z % x)) := by
  conv_lhs => rw [← Nat.mod_add_div z x]
  rw [show y * (z % x + x * (z / x)) = y * (z % x) + x * (y * (z / x)) by ring]
  exact Nat.gcd_add_mul_left_right _ _ _

end LemmaTree.Nat
