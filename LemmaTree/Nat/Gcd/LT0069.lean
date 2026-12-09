/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# LT-0069 · Karelerin EBOB'u = EBOB'un karesi

`Nat.gcd (x * x) (y * y) = Nat.gcd x y * Nat.gcd x y`

Keşif oturumu 2026-12-09-gcd1, aday 5. Mathlib'de üslü biçimi var; bu çarpım biçimi motorun diliyle uyumlu olsun diye eklendi.

---
id: LT-0069
name: LemmaTree.Nat.gcd_mul_self_eq_gcd_mul_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: karisik
mathlib: benzer: Nat.pow_gcd_pow (üs biçimiyle)
tags: [gcd, mul, kare]
---
-/

namespace LemmaTree.Nat

/-- Karelerin EBOB'u = EBOB'un karesi: `Nat.gcd (x * x) (y * y) = Nat.gcd x y * Nat.gcd x y` -/
theorem gcd_mul_self_eq_gcd_mul_gcd (x y : Nat) :
    Nat.gcd (x * x) (y * y) = Nat.gcd x y * Nat.gcd x y := by
  simpa [sq] using (Nat.pow_gcd_pow (k := 2) (n := x) (m := y))

end LemmaTree.Nat
