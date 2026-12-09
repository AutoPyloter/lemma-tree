/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Sum.LT0199

/-!
# LT-0201 · φ*φ: Σ_{k≤n} φ(ebob(n,k)) = Σ_{d|n} φ(d)·φ(n/d)

`∑ k ∈ Finset.Icc 1 n, Nat.totient (Nat.gcd n k) = ∑ d ∈ n.divisors, Nat.totient d * Nat.totient (n / d)`

Toplam motoru (kesif/toplam.py, 10 Aralık 2026) bu özdeşliği kendi başına buldu (n ≤ 60'ta bulundu, n ≤ 1500'e kadar sınandı); kanıtı Cesàro teoreminin (LT-0199) özel durumu. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0201
name: LemmaTree.Nat.sum_totient_gcd
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [toplam, ebob, totient]
---
-/

namespace LemmaTree.Nat

/-- φ*φ: Σ_{k≤n} φ(ebob(n,k)) = Σ_{d|n} φ(d)·φ(n/d): `∑ k ∈ Finset.Icc 1 n, Nat.totient (Nat.gcd n k) = ∑ d ∈ n.divisors, Nat.totient d * Nat.totient (n / d)` -/
theorem sum_totient_gcd (n : ℕ) :
    ∑ k ∈ Finset.Icc 1 n, Nat.totient (Nat.gcd n k) = ∑ d ∈ n.divisors, Nat.totient d * Nat.totient (n / d) := by
  exact LemmaTree.Nat.cesaro Nat.totient n

end LemmaTree.Nat
