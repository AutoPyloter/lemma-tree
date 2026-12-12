/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0168

/-!
# LT-0225 · Karşılıklı kesik farkların ebob çarpımı

`Nat.gcd x (x - y) * Nat.gcd y (y - x) = Nat.gcd x y * min x y`

LT-0168'in iki örneğinden (x, y ve y, x) türetildi: her iki ebob min biçimine çevrilir; küçük olan sayı kendi ebob'una, öbürü ebob(x, y)'ye iner. Bakım turu 2026-12-12'de yapay zekâ yardımıyla yazıldı.

---
id: LT-0225
name: LemmaTree.Nat.gcd_tsub_mul_gcd_tsub_eq_gcd_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-12
method: elle-turetim
mathlib: none
tags: [ebob, tsub, min, turetim]
---
-/

namespace LemmaTree.Nat

/-- Karşılıklı kesik farkların ebob çarpımı: `Nat.gcd x (x - y) * Nat.gcd y (y - x) = Nat.gcd x y * min x y` -/
theorem gcd_tsub_mul_gcd_tsub_eq_gcd_mul_min (x y : Nat) :
    Nat.gcd x (x - y) * Nat.gcd y (y - x) = Nat.gcd x y * min x y := by
  rw [gcd_tsub_eq_gcd_min x y, gcd_tsub_eq_gcd_min y x]
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h, Nat.min_eq_right h, Nat.gcd_self, Nat.gcd_comm y x, Nat.mul_comm]
  · rw [Nat.min_eq_right h, Nat.min_eq_left h, Nat.gcd_self]

end LemmaTree.Nat
