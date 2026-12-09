/-
Copyright (c) 2026 Abdulkadir Özcan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# LT-0135 · x'in kendi katına göre kalanı

`x % (x * y) = x * min x (1 % y)`

Günlük keşif 2026-12-09-genis-mod2'de 100 bin girdilik sayısal testi geçen ama otomatik taktiklerle kanıtlanamayan bir varsayımdı; kanıtı elle (yapay zekâ yardımıyla) yazıldı. Mathlib taraması (exact?): bulunamadı.

---
id: LT-0135
name: LemmaTree.Nat.mod_mul_self_eq_mul_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: yapay-zeka
mathlib: none
tags: [mod, min]
---
-/

namespace LemmaTree.Nat

/-- x'in kendi katına göre kalanı: `x % (x * y) = x * min x (1 % y)` -/
theorem mod_mul_self_eq_mul_min (x y : Nat) :
    x % (x * y) = x * min x (1 % y) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  · rcases Nat.lt_or_ge y 2 with hy | hy
    · interval_cases y
      · simp [min_eq_right (show 1 ≤ x from hx)]
      · simp
    · rw [Nat.mod_eq_of_lt (by nlinarith), Nat.mod_eq_of_lt (by omega), min_eq_right (show 1 ≤ x from hx)]; simp

end LemmaTree.Nat
