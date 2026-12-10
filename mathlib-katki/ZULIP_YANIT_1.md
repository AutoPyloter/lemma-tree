# Reply to Snir Broshi (Zulip, 10 Dec 2026)

Thanks! Done — all three suggestions, on master 4ff82958:

In `Mathlib/Data/Nat/Totient.lean`:
```lean
theorem Nat.count_map_gcd_range {n d : ℕ} (hd : d ∣ n) :
    ((Multiset.range n).map n.gcd).count d = φ (n / d)

theorem Nat.map_gcd_range (n : ℕ) :
    (Multiset.range n).map n.gcd = n.divisors.val.bind fun d ↦ .replicate (φ (n / d)) d

theorem Nat.sum_range_apply_gcd {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ → M) :
    ∑ k ∈ range n, f (n.gcd k) = ∑ d ∈ n.divisors, φ (n / d) • f d
```
In `Mathlib/NumberTheory/ArithmeticFunction/Totient.lean`:
```lean
theorem ArithmeticFunction.sum_range_apply_gcd [Semiring R] (f : ArithmeticFunction R) (n : ℕ) :
    ∑ k ∈ Finset.range n, f (n.gcd k) = (f * totient) n

theorem ArithmeticFunction.sum_range_gcd (n : ℕ) :
    ∑ k ∈ Finset.range n, n.gcd k = (.id * totient) n   -- Pillai, A018804
```
I kept the `Nat` sum version because it works for any `AddCommMonoid`. The `ArithmeticFunction` version needs `f 0 = 0` and a semiring. Happy to drop it if you prefer just the `ArithmeticFunction` one.

I used the `bind`/`replicate` spelling. It was the easiest to prove via `count_bind`.

Renamed `comp` → `apply`. Everything builds without warnings, `lint-style`/`runLinter` pass, and `exact?` finds none of the statements on master. Shall I open the PR?
