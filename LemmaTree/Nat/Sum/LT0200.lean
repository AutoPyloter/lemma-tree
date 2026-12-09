/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Sum.LT0199

/-!
# LT-0200 · Pillai özdeşliği: Σ_{k≤n} ebob(n,k) = Σ_{d|n} d·φ(n/d)

`∑ k ∈ Finset.Icc 1 n, Nat.gcd n k = ∑ d ∈ n.divisors, d * Nat.totient (n / d)`

Toplam motoru (kesif/toplam.py, 10 Aralık 2026) bu özdeşliği kendi başına buldu (n ≤ 60'ta bulundu, n ≤ 1500'e kadar sınandı); kanıtı Cesàro teoreminin (LT-0199) özel durumu. Mathlib taraması (exact?): bulunamadı. Klasik sonuç: S. S. Pillai (1933), OEIS A018804.

---
id: LT-0200
name: LemmaTree.Nat.pillai
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [toplam, ebob, totient, pillai]
---
-/

namespace LemmaTree.Nat

/-- Pillai özdeşliği: Σ_{k≤n} ebob(n,k) = Σ_{d|n} d·φ(n/d): `∑ k ∈ Finset.Icc 1 n, Nat.gcd n k = ∑ d ∈ n.divisors, d * Nat.totient (n / d)` -/
theorem pillai (n : ℕ) :
    ∑ k ∈ Finset.Icc 1 n, Nat.gcd n k = ∑ d ∈ n.divisors, d * Nat.totient (n / d) := by
  exact LemmaTree.Nat.cesaro id n

end LemmaTree.Nat
