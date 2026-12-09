/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062

/-!
# LT-0070 · Toplamla EBOB'da kareleri değiştirme

`Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (y * y)`

LT-0062 (çarpanı kaydırma) iki kez uygulanır: gcd(x+y, x·x) = gcd(x+y, y·x) = gcd(x+y, x·y) = gcd(x+y, y·y).

---
id: LT-0070
name: LemmaTree.Nat.gcd_add_mul_self_eq_gcd_add_mul_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: elle-turetim
mathlib: none
tags: [gcd, kare, türetilmiş]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da kareleri değiştirme: `Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (y * y)` -/
theorem gcd_add_mul_self_eq_gcd_add_mul_self (x y : Nat) :
    Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (y * y) := by
  rw [gcd_add_mul_left_eq_gcd_add_mul_right x y x, Nat.mul_comm y x,
    gcd_add_mul_left_eq_gcd_add_mul_right x y y]

end LemmaTree.Nat
