/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0154 · Kalandan böleni çıkarmak

`((x % y) - y) % z = ((x % y) % z) - y`

Günlük keşif 2026-12-09-mod-d'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0154
name: LemmaTree.Nat.mod_tsub_self_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, tsub]
---
-/

namespace LemmaTree.Nat

/-- Kalandan böleni çıkarmak: `((x % y) - y) % z = ((x % y) % z) - y` -/
theorem mod_tsub_self_mod (x y z : Nat) :
    ((x % y) - y) % z = ((x % y) % z) - y := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  · have h1 := Nat.mod_lt x hy
    have h2 := Nat.mod_le (x % y) z
    rw [show x % y - y = 0 by omega, Nat.zero_mod]
    omega

end LemmaTree.Nat
