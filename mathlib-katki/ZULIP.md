# Zulip message draft

**Stream:** `#mathlib4` (or `#Is there code for X?`)
**Topic:** `Cesàro's gcd-sum formula / Pillai's function`

---

Hi! I'd like to contribute two small lemmas to `Mathlib/Data/Nat/Totient.lean`, right after `Nat.sum_totient'`:

```lean
theorem Nat.sum_range_comp_gcd {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ → M) :
    ∑ k ∈ range n, f (n.gcd k) = ∑ d ∈ n.divisors, φ (n / d) • f d

theorem Nat.sum_range_gcd (n : ℕ) :
    ∑ k ∈ range n, n.gcd k = ∑ d ∈ n.divisors, φ (n / d) * d   -- Pillai's function, OEIS A018804
```

This is Cesàro's formula. The fibering argument already appears inside the proof of `Nat.sum_totient`, but as far as I can tell the general statement isn't in Mathlib: `exact?` fails on both statements on current master (58222e86). Also, `grep` finds no `pillai`/`gcd`-sum lemma.

The proof is 8 lines, using `sum_fiberwise_of_maps_to` and `totient_div_of_dvd`. It builds without warnings, and `lint-style` and `runLinter` pass.

Questions:
1. Is `Totient.lean` the right home, or would `ArithmeticFunction` be preferred (e.g. stated as a Dirichlet convolution `f * φ`)?
2. Are the names `sum_range_comp_gcd` / `sum_range_gcd` OK?

Disclosure: these lemmas were found by an automated search in my project [Lemma Tree](https://github.com/AutoPyloter/lemma-tree), and the proof was written with AI assistance (Claude). I've checked and understand the proof, and I will handle the review myself.
