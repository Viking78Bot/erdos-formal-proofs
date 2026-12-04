# Erdős Problem 1052 — Formal Proofs (`ErdosFormalProofs`)

Machine-checked Lean 4 (`v4.36.0`, Mathlib) formalization for **Erdős Problem #1052**
([erdosproblems.com/1052](https://www.erdosproblems.com/1052)), structured for the
[Palomar Registry](https://palomar-registry.org/) (submissions via
https://submit.palomar-registry.org/) and compatible with
[`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures).

## Proved Theorems (`0 sorryAx`)

* `Erdos1052.subbarao_warren_v2_le_two`: Any unitary perfect number `n` with
  `n.factorization 2 ≤ 2` belongs to `{6, 60, 90}`
  (M. V. Subbarao & L. J. Warren, *Canad. Math. Bull.* 9 (1966), 147–153).
* `Erdos1052.isUnitaryPerfect_v2_le_two_iff`: Complete bidirectional characterization
  `(IsUnitaryPerfect n ∧ n.factorization 2 ≤ 2) ↔ n ∈ ({6, 60, 90} : Set ℕ)`.
* `Erdos1052.even_of_isUnitaryPerfect`: Every unitary perfect number is even.
* `Erdos1052.isUnitaryPerfect_87360`: Fast multiplicative proof that
  `87360 = 2^6 * 3 * 5 * 7 * 13` is unitary perfect.

## Verification

* Trusted statement surface: `Challenge.lean`
* Full proof library: `ErdosFormalProofs/Erdos1052.lean` (re-exported by `Solution.lean`)
* Comparator configuration: `comparator.json`
* Metadata: `formalization.yaml`
