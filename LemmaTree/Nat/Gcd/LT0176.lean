/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0108
import LemmaTree.Nat.Gcd.LT0166

/-!
# LT-0176 · Toplamla EBOB'da xy yerine x·(x mod (x+y))

`Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (x * (x % (x + y)))`

Türetme motoru (tur 8) LT-0108 ve LT-0166'yı zincirledi. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0176
name: LemmaTree.Nat.gcd_add_mul_eq_gcd_add_mul_mod_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-2, ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da xy yerine x·(x mod (x+y)): `Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (x * (x % (x + y)))` -/
theorem gcd_add_mul_eq_gcd_add_mul_mod_self (x y : Nat) :
    Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (x * (x % (x + y))) := by
  exact ((LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) x x)

end LemmaTree.Nat
