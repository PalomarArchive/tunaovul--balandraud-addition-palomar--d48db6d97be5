module

public import BalandraudAddition

/-!
# Balandraud's addition theorem in `ℤ/pℤ`: proof

The proof development is in `BalandraudAddition/Proof.lean`, which proves
`Balandraud.Addition.addition_nonempty : Balandraud.Addition.statement_nonempty` and
`Balandraud.Addition.addition : Balandraud.Addition.statement`, both from the more general
`Balandraud.Addition.card_sumsGE` (the subsets with at least `α` elements, for every `α`). The
types of the two theorems below are the bodies of those propositions
(`BalandraudAddition/Statement.lean`), where `nsums` and `sums` are defined.

Comparator checks that each theorem has the same type here as in `Challenge.lean`, that the
definitions they use agree, and that the proofs use only `propext`, `Classical.choice` and
`Quot.sound`.
-/

public section

namespace Balandraud.Addition

/-- **Balandraud's addition theorem, nonempty subsets.** See `Challenge.lean`. -/
theorem addition_theorem_nonempty :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (A.card * (A.card + 1) / 2) ≤ (nsums A).card :=
  addition_nonempty

/-- **Balandraud's addition theorem, all subsets.** See `Challenge.lean`. -/
theorem addition_theorem :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (1 + A.card * (A.card + 1) / 2) ≤ (sums A).card :=
  addition

end Balandraud.Addition
