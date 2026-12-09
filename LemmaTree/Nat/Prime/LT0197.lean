/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0197 · Asal p için φ(p) + 1 = p

`Nat.totient (Nat.minFac x) = Nat.totient (1 + Nat.totient (Nat.minFac x))`

Verime göre seçilen keşif oturumu (+, φ, minFac) buldu, 100 bin sayısal testi geçti; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0197
name: LemmaTree.Nat.totient_minFac_eq_totient_one_add
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-10
method: yapay-zeka
mathlib: none
tags: [asal, minFac, totient]
---
-/

namespace LemmaTree.Nat

/-- Asal p için φ(p) + 1 = p: `Nat.totient (Nat.minFac x) = Nat.totient (1 + Nat.totient (Nat.minFac x))` -/
theorem totient_minFac_eq_totient_one_add (x : Nat) :
    Nat.totient (Nat.minFac x) = Nat.totient (1 + Nat.totient (Nat.minFac x)) := by
  rcases eq_or_ne x 1 with rfl | h
  · simp [Nat.totient_two]
  · have hq := Nat.minFac_prime h
    have h2 := hq.two_le
    rw [Nat.totient_prime hq, show 1 + (Nat.minFac x - 1) = Nat.minFac x by omega, Nat.totient_prime hq]

end LemmaTree.Nat
