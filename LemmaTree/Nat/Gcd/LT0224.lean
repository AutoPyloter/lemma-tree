/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0168
import LemmaTree.Nat.Gcd.LT0195

/-!
# LT-0224 · İki yönlü kesik farkın ebob çarpımı

`Nat.gcd x (x - y) * Nat.gcd x (y - x) = x * Nat.gcd x y`

LT-0168 ve LT-0195'ten türetildi: iki ebob, min ve max biçimlerine çevrilir; x ≤ y ve y ≤ x durumlarında birinden biri ebob(x, x) = x olur. Bakım turu 2026-12-12'de yapay zekâ yardımıyla yazıldı.

---
id: LT-0224
name: LemmaTree.Nat.gcd_tsub_mul_gcd_tsub_eq_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-12
method: elle-turetim
mathlib: none
tags: [ebob, tsub, turetim]
---
-/

namespace LemmaTree.Nat

/-- İki yönlü kesik farkın ebob çarpımı: `Nat.gcd x (x - y) * Nat.gcd x (y - x) = x * Nat.gcd x y` -/
theorem gcd_tsub_mul_gcd_tsub_eq_mul_gcd (x y : Nat) :
    Nat.gcd x (x - y) * Nat.gcd x (y - x) = x * Nat.gcd x y := by
  rw [gcd_tsub_eq_gcd_min x y, ← gcd_max_eq_gcd_tsub x y]
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h, Nat.max_eq_right h, Nat.gcd_self]
  · rw [Nat.min_eq_right h, Nat.max_eq_left h, Nat.gcd_self, Nat.mul_comm]

end LemmaTree.Nat
