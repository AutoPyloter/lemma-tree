/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0062
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0115

/-!
# LT-0122 · Toplamla EBOB'da xy yerine x(x + 2y)

`Nat.gcd (x + y) (y * x) = Nat.gcd (x + y) (x * (x + y + y))`

Türetme motoru v2 (tur 4) LT-0062, LT-0067, LT-0115 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0122
name: LemmaTree.Nat.gcd_add_mul_comm_eq_gcd_mul_add_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da xy yerine x(x + 2y): `Nat.gcd (x + y) (y * x) = Nat.gcd (x + y) (x * (x + y + y))` -/
theorem gcd_add_mul_comm_eq_gcd_mul_add_add (x y : Nat) :
    Nat.gcd (x + y) (y * x) = Nat.gcd (x + y) (x * (x + y + y)) := by
  exact (((LemmaTree.Nat.gcd_add_mul_left_eq_gcd_add_mul_right x y x).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x x)).trans (LemmaTree.Nat.gcd_add_mul_add_left_eq_right x y)

end LemmaTree.Nat
