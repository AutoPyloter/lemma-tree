/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0122

/-!
# LT-0123 · Toplamla EBOB'da xy yerine y(2x + y)

`Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (y * (x + y + x))`

Türetme motoru v2 (tur 5) LT-0067, LT-0122 lemmalarını 3 adımlık en kısa zincirle birleştirerek buldu. Kütüphane olmadan omega, grind, simp ve durum ayrımı taktikleriyle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0123
name: LemmaTree.Nat.gcd_add_mul_eq_gcd_mul_two_add_comm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-3]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da xy yerine y(2x + y): `Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (y * (x + y + x))` -/
theorem gcd_add_mul_eq_gcd_mul_two_add_comm (x y : Nat) :
    Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (y * (x + y + x)) := by
  exact (((LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x y)).trans (LemmaTree.Nat.gcd_add_mul_comm_eq_gcd_mul_add_add x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) y x)

end LemmaTree.Nat
