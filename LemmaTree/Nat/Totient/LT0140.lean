/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0140 · 3 ve üstünde φ en az 2

`2 ≤ Nat.totient n`

Totient keşif oturumlarındaki varsayımların kanıtı için yazılan yardımcı lemma. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0140
name: LemmaTree.Nat.two_le_totient
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient]
---
-/

namespace LemmaTree.Nat

/-- 3 ve üstünde φ en az 2: `2 ≤ Nat.totient n` -/
theorem two_le_totient (n : Nat) (h : 3 ≤ n) :
    2 ≤ Nat.totient n := by
  have hp : 0 < Nat.totient n := Nat.totient_pos.2 (by omega)
  have h1 : Nat.totient n ≠ 1 := by
    rw [Ne, Nat.totient_eq_one_iff]; omega
  omega

end LemmaTree.Nat
