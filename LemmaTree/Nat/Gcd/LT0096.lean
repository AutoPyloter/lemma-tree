/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.TSubMaxMin.LT0018
import LemmaTree.Nat.Gcd.LT0063

/-!
# LT-0096 · İki yönlü farkların maksimumu = EBOB'u

`max (x - y) (y - x) = Nat.gcd (x - y) (y - x)`

Keşif oturumu 2026-12-09-sabah2 bu eşitliği aday olarak buldu; kütüphanede iki lemma ile türetilir: mutlak fark hem maksimuma (LT-0018) hem EBOB'a (LT-0063) eşit.

---
id: LT-0096
name: LemmaTree.Nat.max_sub_sub_eq_gcd_sub_sub
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [gcd, max, tsub, mutlak-fark, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- İki yönlü farkların maksimumu = EBOB'u: `max (x - y) (y - x) = Nat.gcd (x - y) (y - x)` -/
theorem max_sub_sub_eq_gcd_sub_sub (x y : Nat) :
    max (x - y) (y - x) = Nat.gcd (x - y) (y - x) := by
  rw [← sub_add_sub_eq_max_sub_sub, sub_add_sub_eq_gcd_sub_sub]

end LemmaTree.Nat
