# PR draft

**Title:** `feat(Data/Nat/Totient): the multiset of `gcd n k`, Cesàro's formula and Pillai's function`

**Body:**

---

Add `Nat.sum_range_comp_gcd` (Cesàro's formula):

    ∑ k ∈ range n, f (n.gcd k) = ∑ d ∈ n.divisors, φ (n / d) • f d

for `f : ℕ → M` with `M` an `AddCommMonoid`. Also add the special case `Nat.sum_range_gcd` (Pillai's arithmetical function, OEIS A018804).

The proof fibers `range n` by `n.gcd` and uses `totient_div_of_dvd` to count each fiber. This is the same argument as in `sum_totient`, but stated in general form.

Zulip discussion: <link to the thread>

AI disclosure: these lemmas were found by automated search in [Lemma Tree](https://github.com/AutoPyloter/lemma-tree), and the proof was drafted with AI assistance (Claude). I have reviewed it.

---
