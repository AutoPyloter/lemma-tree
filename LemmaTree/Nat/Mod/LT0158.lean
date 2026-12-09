/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0158 · x mod (x mod y), hem x'ten hem y'den küçük

`(x % (x % y)) % x = (x % (x % y)) % y`

Günlük keşif 2026-12-09-mod-c'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0158
name: LemmaTree.Nat.mod_mod_self_mod_eq
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod]
---
-/

namespace LemmaTree.Nat

/-- x mod (x mod y), hem x'ten hem y'den küçük: `(x % (x % y)) % x = (x % (x % y)) % y` -/
theorem mod_mod_self_mod_eq (x y : Nat) :
    (x % (x % y)) % x = (x % (x % y)) % y := by
  rcases Nat.eq_zero_or_pos y with rfl | hy
  · simp
  rcases Nat.eq_zero_or_pos (x % y) with h0 | hr
  · rw [h0, Nat.mod_zero, Nat.mod_self, h0]
  · have a := Nat.mod_lt x hr
    have b := Nat.mod_lt x hy
    have c := Nat.mod_le x y
    rw [Nat.mod_eq_of_lt (show x % (x % y) < x by omega), Nat.mod_eq_of_lt (show x % (x % y) < y by omega)]

end LemmaTree.Nat
