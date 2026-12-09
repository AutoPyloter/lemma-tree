/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LemmaTree.Nat.Gcd.LT0166
import LemmaTree.Nat.Gcd.LT0067
import LemmaTree.Nat.Gcd.LT0122

/-!
# LT-0175 · Toplamla EBOB'da kalanlarla çapraz simetri

`Nat.gcd (x + y) (x * (y % (x + y))) = Nat.gcd (x + y) (y * (x % (x + y)))`

Türetme motoru (tur 8) LT-0166, LT-0067, LT-0122 ve LT-0166'yı 4 adımlık zincirle birleştirdi; yeni EBOB-mod tohumunu 4. nesil EBOB dalına bağlar. Kütüphane olmadan standart taktiklerle kanıtlanamadı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0175
name: LemmaTree.Nat.gcd_add_mul_mod_symm
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: turetme-motoru
mathlib: none
tags: [turetme, zincir-4, ebob, mod]
---
-/

namespace LemmaTree.Nat

/-- Toplamla EBOB'da kalanlarla çapraz simetri: `Nat.gcd (x + y) (x * (y % (x + y))) = Nat.gcd (x + y) (y * (x % (x + y)))` -/
theorem gcd_add_mul_mod_symm (x y : Nat) :
    Nat.gcd (x + y) (x * (y % (x + y))) = Nat.gcd (x + y) (y * (x % (x + y))) := by
  exact ((((LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_add (x + y) x y)).trans (LemmaTree.Nat.gcd_add_mul_comm_eq_gcd_mul_add_add x y).symm).trans (LemmaTree.Nat.gcd_mul_eq_gcd_mul_mod (x + y) y x)

end LemmaTree.Nat
