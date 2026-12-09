/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0168 · ebob(x, x − y) = ebob(x, min x y)

`Nat.gcd x (x - y) = Nat.gcd x (min x y)`

Keşif oturumu 2026-12-09-s-f'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0168
name: LemmaTree.Nat.gcd_tsub_eq_gcd_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [ebob, tsub, min]
---
-/

namespace LemmaTree.Nat

/-- ebob(x, x − y) = ebob(x, min x y): `Nat.gcd x (x - y) = Nat.gcd x (min x y)` -/
theorem gcd_tsub_eq_gcd_min (x y : Nat) :
    Nat.gcd x (x - y) = Nat.gcd x (min x y) := by
  rcases le_total x y with h | h
  · rw [Nat.sub_eq_zero_of_le h, min_eq_left h, Nat.gcd_zero_right, Nat.gcd_self]
  · rw [min_eq_right h]
    exact Nat.gcd_self_sub_right h

end LemmaTree.Nat
