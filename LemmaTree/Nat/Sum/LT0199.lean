/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import LemmaTree.Nat.Sum.LT0198

/-!
# LT-0199 · Cesàro teoremi: Σ_{k≤n} F(ebob(n,k)) = Σ_{d|n} F(d)·φ(n/d)

`∑ k ∈ Finset.Icc 1 n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)`

Toplam motoru (kesif/toplam.py) Pillai ve φ*φ özdeşliklerini n ≤ 1500'e kadar sınanmış aday olarak buldu; bu genel teorem onların ortak kanıtı olarak elle (yapay zekâ yardımıyla) yazıldı. Mathlib'de bu biçimde yok (exact? bulamadı; Mathlib yalnızca sum_totient kanıtının içinde aynı gruplamayı kullanıyor).

---
id: LT-0199
name: LemmaTree.Nat.cesaro
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [toplam, ebob, totient, cesaro]
---
-/

namespace LemmaTree.Nat

/-- Cesàro teoremi: Σ_{k≤n} F(ebob(n,k)) = Σ_{d|n} F(d)·φ(n/d): `∑ k ∈ Finset.Icc 1 n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)` -/
theorem cesaro (F : ℕ → ℕ) (n : ℕ) :
    ∑ k ∈ Finset.Icc 1 n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  have h1 : ∑ k ∈ Finset.Icc 1 n, F (Nat.gcd n k) = ∑ k ∈ Finset.range n, F (Nat.gcd n (1 + k)) := by
    rw [show Finset.Icc 1 n = Finset.Ico 1 (n + 1) by ext; simp [Nat.lt_succ_iff],
        Finset.sum_Ico_eq_sum_range]; simp
  have h2 : ∑ k ∈ Finset.range n, F (Nat.gcd n (1 + k)) = ∑ k ∈ Finset.range n, F (Nat.gcd n k) := by
    have a := Finset.sum_range_succ' (fun k => F (Nat.gcd n k)) n
    have b := Finset.sum_range_succ (fun k => F (Nat.gcd n k)) n
    simp only [Nat.gcd_zero_right, Nat.gcd_self] at a b
    simp only [Nat.add_comm 1]
    omega
  rw [h1, h2, LemmaTree.Nat.cesaro_range F n hn.ne']

end LemmaTree.Nat
