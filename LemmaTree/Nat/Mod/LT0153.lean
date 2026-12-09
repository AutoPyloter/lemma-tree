/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0153 · Kesik farkın kalanı, bölenden çıkarılınca

`((x - y) % z) - z = ((x % z) - y) - z`

Günlük keşif 2026-12-09-mod-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0153
name: LemmaTree.Nat.tsub_mod_tsub_self
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, tsub]
---
-/

namespace LemmaTree.Nat

/-- Kesik farkın kalanı, bölenden çıkarılınca: `((x - y) % z) - z = ((x % z) - y) - z` -/
theorem tsub_mod_tsub_self (x y z : Nat) :
    ((x - y) % z) - z = ((x % z) - y) - z := by
  rcases Nat.eq_zero_or_pos z with rfl | hz
  · simp
  · have h1 := Nat.mod_lt (x - y) hz
    have h2 := Nat.mod_lt x hz
    omega

end LemmaTree.Nat
