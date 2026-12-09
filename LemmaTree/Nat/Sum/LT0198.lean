/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0198 · Cesàro: ebob'a göre gruplanan toplam (range sürümü)

`∑ k ∈ Finset.range n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)`

Toplam motoru (kesif/toplam.py) Pillai ve φ*φ özdeşliklerini n ≤ 1500'e kadar sınanmış aday olarak buldu; bu genel teorem onların ortak kanıtı olarak elle (yapay zekâ yardımıyla) yazıldı. Mathlib'de bu biçimde yok (exact? bulamadı; Mathlib yalnızca sum_totient kanıtının içinde aynı gruplamayı kullanıyor).

---
id: LT-0198
name: LemmaTree.Nat.cesaro_range
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [toplam, ebob, totient, cesaro]
---
-/

namespace LemmaTree.Nat

/-- Cesàro: ebob'a göre gruplanan toplam (range sürümü): `∑ k ∈ Finset.range n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)` -/
theorem cesaro_range (F : ℕ → ℕ) (n : ℕ) (hn : n ≠ 0) :
    ∑ k ∈ Finset.range n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d) := by
  rw [← Finset.sum_fiberwise_of_maps_to (g := fun k => Nat.gcd n k) (t := n.divisors)]
  · apply Finset.sum_congr rfl
    intro d hd
    have hdn : d ∣ n := Nat.dvd_of_mem_divisors hd
    rw [Finset.sum_congr rfl (fun k hk => by rw [(Finset.mem_filter.1 hk).2]), Finset.sum_const, smul_eq_mul,
        Nat.totient_div_of_dvd hdn, mul_comm]
  · intro k _
    exact Nat.mem_divisors.2 ⟨Nat.gcd_dvd_left n k, hn⟩

end LemmaTree.Nat
