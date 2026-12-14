module

public import Mathlib

/-!
# Balandraud's addition theorem in `ℤ/pℤ`: statement

Let `p` be a prime and `A ⊆ ℤ/pℤ` a set that contains no pair `a, -a`, i.e. `A ∩ (-A) = ∅` (so in
particular `0 ∉ A`). Balandraud proved (*An addition theorem and maximal zero-sum free sets in
ℤ/pℤ*, Israel J. Math. 188 (2012), 405–429, main theorem) that
1. the sums of the nonempty subsets of `A` take at least `min(p, |A|(|A|+1)/2)` distinct values
   (`Balandraud.Addition.addition_theorem_nonempty`);
2. the sums of all subsets of `A`, the empty sum `0` included, take at least
   `min(p, 1 + |A|(|A|+1)/2)` distinct values (`Balandraud.Addition.addition_theorem`).

The second form is stronger when `0` is the sum of a nonempty subset of `A`. Both bounds are
sharp: for odd `p` and `d(d+1)/2 < p`, the set `A = {1, …, d}` satisfies the hypothesis and its
nonempty subset sums are exactly `1, …, d(d+1)/2`.

## Conventions

* `nsums A` is the finite set of the values `∑_{x ∈ S} x` over the nonempty subsets `S ⊆ A`, and
  `sums A` the same over all subsets `S ⊆ A`, the empty one (sum `0`) included. Their cardinality
  is the number of distinct values.
* The hypothesis `∀ a ∈ A, -a ∉ A` is `A ∩ (-A) = ∅`. For `p = 2` it forces `A = ∅` (every
  element of `ZMod 2` is its own negative), and both bounds are trivial.
* `|A|(|A|+1)` is even, so `/ 2` (natural-number division) is exact.
* The statement quantifies over all natural numbers `p` with `p.Prime`.
* The types of the two theorems are, word for word, the bodies of the propositions
  `Balandraud.Addition.statement_nonempty` and `Balandraud.Addition.statement` in
  `BalandraudAddition/Statement.lean`, which the proof development proves.
-/

@[expose] public section

open Finset

namespace Balandraud.Addition

/-- `Σ*(A)`: the sums of the nonempty subsets of `A`. -/
def nsums {p : ℕ} (A : Finset (ZMod p)) : Finset (ZMod p) :=
  (A.powerset.filter (·.Nonempty)).image (fun S => ∑ x ∈ S, x)

/-- `Σ(A)`: the sums of all subsets of `A`, the empty sum `0` included. -/
def sums {p : ℕ} (A : Finset (ZMod p)) : Finset (ZMod p) :=
  A.powerset.image (fun S => ∑ x ∈ S, x)

/-- **Balandraud's addition theorem, nonempty subsets.** If `p` is prime and `A ⊆ ZMod p`
contains no pair `a, -a`, then the nonempty subsets of `A` have at least `min(p, |A|(|A|+1)/2)`
distinct sums. -/
theorem addition_theorem_nonempty :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (A.card * (A.card + 1) / 2) ≤ (nsums A).card := by
  sorry

/-- **Balandraud's addition theorem, all subsets.** If `p` is prime and `A ⊆ ZMod p` contains no
pair `a, -a`, then the subsets of `A`, the empty one included, have at least
`min(p, 1 + |A|(|A|+1)/2)` distinct sums. -/
theorem addition_theorem :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (1 + A.card * (A.card + 1) / 2) ≤ (sums A).card := by
  sorry

end Balandraud.Addition
