/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0174 · φ(x mod y) < y

`Nat.totient (x % y) = Nat.totient (x % y) % y`

Keşif oturumu 2026-12-09-s-b'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0174
name: LemmaTree.Nat.totient_mod_eq_mod
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [totient, mod]
---
-/

namespace LemmaTree.Nat

/-- φ(x mod y) < y: `Nat.totient (x % y) = Nat.totient (x % y) % y` -/
theorem totient_mod_eq_mod (x y : Nat) :
    Nat.totient (x % y) = Nat.totient (x % y) % y := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  · exact (Nat.mod_eq_of_lt (lt_of_le_of_lt (Nat.totient_le _) (Nat.mod_lt x hy))).symm

end LemmaTree.Nat
