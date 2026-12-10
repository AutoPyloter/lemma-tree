/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# LT-0212 · EBOB, toplam ve büyük olanla korunur

`Nat.gcd x y = Nat.gcd (x + y) (max x y)`

Günlük keşif 2026-12-09-6, aday 4. Mathlib taraması: yok.

LT-0092'nin (`Nat.gcd (x + y) (min x y)`) max karşılığı: `x + y - max x y = min x y` olduğundan EBOB değişmez.

---
id: LT-0212
name: LemmaTree.Nat.gcd_eq_gcd_add_max
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: kesif-motoru-v1
mathlib: none
tags: [gcd, max, add]
---
-/

namespace LemmaTree.Nat

/-- EBOB, toplam ve büyük olanla korunur: `Nat.gcd x y = Nat.gcd (x + y) (max x y)` -/
theorem gcd_eq_gcd_add_max (x y : Nat) :
    Nat.gcd x y = Nat.gcd (x + y) (max x y) := by
  (simp only [min_def, max_def] <;> split_ifs <;> simp_all [Nat.gcd_comm, Nat.gcd_self, Nat.gcd_zero_left, Nat.gcd_zero_right] <;> omega)

end LemmaTree.Nat
