# Balandraud's addition theorem in Lean 4: Palomar entry

A [Palomar](https://palomar-registry.org/) submission of a complete Lean 4 / Mathlib proof of
Balandraud's addition theorem: if $p$ is prime and $A \subseteq \mathbb{Z}/p\mathbb{Z}$ contains
no pair $a, -a$, then the nonempty subsets of $A$ have at least $\min\{p, |A|(|A|+1)/2\}$ distinct
sums, and all subsets, the empty one included, have at least $\min\{p, 1 + |A|(|A|+1)/2\}$.
The set $\{1,\dots,d\}$ shows that both bounds are sharp.

Submissions go through the form at https://submit.palomar-registry.org/.

## The statement

`Challenge.lean` imports Mathlib only:

```lean
def Balandraud.Addition.nsums {p : ℕ} (A : Finset (ZMod p)) : Finset (ZMod p) :=
  (A.powerset.filter (·.Nonempty)).image (fun S => ∑ x ∈ S, x)

def Balandraud.Addition.sums {p : ℕ} (A : Finset (ZMod p)) : Finset (ZMod p) :=
  A.powerset.image (fun S => ∑ x ∈ S, x)

theorem Balandraud.Addition.addition_theorem_nonempty :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (A.card * (A.card + 1) / 2) ≤ (nsums A).card

theorem Balandraud.Addition.addition_theorem :
    ∀ p : ℕ, p.Prime → ∀ A : Finset (ZMod p), (∀ a ∈ A, -a ∉ A) →
      min p (1 + A.card * (A.card + 1) / 2) ≤ (sums A).card
```

## Layout

- `Challenge.lean`: the statements above, with `sorry`.
- `Solution.lean`: the same theorems, proved by `Balandraud.Addition.addition_nonempty` and
  `Balandraud.Addition.addition`.
- `BalandraudAddition/Statement.lean`: `nsums`, `sums` and the propositions `statement_nonempty`
  and `statement`, whose bodies are the types of the two theorems.
- `BalandraudAddition/Proof.lean`: the proof (about 1,540 lines).
- `comparator.json`, `formalization.yaml`: Palomar metadata.

## The proof

The proof follows Balandraud's polynomial-method argument (*Addition theorems in
$\mathbb{F}_p$ via the polynomial method*, arXiv:1702.06419) and proves its Theorem 2 for every
$\alpha \le |A|$: the subsets with at least $\alpha$ elements have at least
$\min\{p, |A|(|A|+1)/2 - \alpha(\alpha+1)/2 + 1\}$ distinct sums
(`Balandraud.Addition.card_sumsGE`). The two compared theorems are the cases $\alpha = 1$ and
$\alpha = 0$. The key coefficient is shown to be nonzero with a reverse Combinatorial
Nullstellensatz on a grid of integers; no coefficient is computed. The header of
`BalandraudAddition/Proof.lean` describes its six parts.

This repository is a port of `Balandraud/Addition.lean` in
[balandraud-lean](https://github.com/tunaovul/balandraud-lean/tree/be42d6530e9f868d12ccd69f95a5c27c73fe7fd2)
(Lean v4.33.1) to Lean v4.35.0, Mathlib `v4.35.0`, and the module system. The mathematical
argument is unchanged. The changes to the proof text are:

- `MvPolynomial.coeff` no longer exists (coefficients are now `AddMonoidAlgebra.coeff`, argument
  order `p.coeff m`): five occurrences of `coeff m p` became `p.coeff m`.
- Deprecated lemma names replaced by their new names: `if_pos` → `ite_eq_left`,
  `if_neg` → `ite_eq_right`, `dif_pos` → `dite_eq_left` (20 occurrences).
- One `ring` that closes its goal only through its `ring_nf` fallback (Lean prints a
  `Try this: ring_nf` note) became `ring_nf`.
- Module headers: every file starts with `module`, uses `public import`, and opens
  `@[expose] public section`.

## Checking

```text
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh     # Linux with bubblewrap, as in Palomar's CI
```

`#print axioms` gives exactly `propext`, `Classical.choice` and `Quot.sound` for both theorems.

## Provenance and AI use

The proof was written by AI agents (Claude Fable 5.2 for the proof; Claude Opus 5.5 for
orchestration, cleanup and this port) in Claude Code, inside a research harness with a locked
statement, kernel-checked verification and standard axioms only. No human wrote the Lean proof;
the human maintainer chose the target and approved the formal statements before any proving. See
`formalization.yaml` for details.

## References

- É. Balandraud, *An addition theorem and maximal zero-sum free sets in ℤ/pℤ*, Israel J. Math.
  188 (2012), 405–429; erratum, Israel J. Math. 192 (2012), 1009–1010.
- É. Balandraud, *Addition theorems in 𝔽_p via the polynomial method*, arXiv:1702.06419.

## Licence

Apache-2.0 (`LICENSE`).
