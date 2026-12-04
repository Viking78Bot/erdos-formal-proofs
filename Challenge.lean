module

public import Mathlib

@[expose] public section

/-!
# Erdős Problem 1052 — Subbarao–Warren Classification for `v₂(n) ≤ 2`

This Challenge module states the definitions of proper unitary divisors and unitary perfect
numbers (matching `google-deepmind/formal-conjectures` `FormalConjectures/ErdosProblems/1052.lean`)
together with the complete unconditional classification of unitary perfect numbers `n` with
`n.factorization 2 ≤ 2` due to Subbarao and Warren (*Canad. Math. Bull.* 9 (1966), 147–153),
the corollary that all unitary perfect numbers are even, and `IsUnitaryPerfect 87360`.
-/

namespace Erdos1052

/-- A proper unitary divisor of `n` is a divisor `d` of `n` with `1 ≤ d < n` and
`Nat.Coprime d (n / d)`. -/
def properUnitaryDivisors (n : ℕ) : Finset ℕ :=
  {d ∈ Finset.Ico 1 n | d ∣ n ∧ d.Coprime (n / d)}

/-- A positive integer `n` is a unitary perfect number if it equals the sum of its proper
unitary divisors. -/
def IsUnitaryPerfect (n : ℕ) : Prop :=
  ∑ i ∈ properUnitaryDivisors n, i = n ∧ 0 < n

/-- Subbarao–Warren (1966): Every unitary perfect number `n` with `n.factorization 2 ≤ 2`
belongs to `{6, 60, 90}`. -/
theorem subbarao_warren_v2_le_two (n : ℕ) (hn : IsUnitaryPerfect n)
    (hv2 : n.factorization 2 ≤ 2) : n ∈ ({6, 60, 90} : Set ℕ) := by
  sorry

/-- All unitary perfect numbers are even. -/
theorem even_of_isUnitaryPerfect (n : ℕ) (hn : IsUnitaryPerfect n) : Even n := by
  sorry

/-- Complete characterization: `n` is unitary perfect with `v₂(n) ≤ 2` if and only if
`n ∈ {6, 60, 90}`. -/
theorem isUnitaryPerfect_v2_le_two_iff (n : ℕ) :
    (IsUnitaryPerfect n ∧ n.factorization 2 ≤ 2) ↔ n ∈ ({6, 60, 90} : Set ℕ) := by
  sorry

/-- `87360 = 2^6 * 3 * 5 * 7 * 13` is a unitary perfect number. -/
theorem isUnitaryPerfect_87360 : IsUnitaryPerfect 87360 := by
  sorry

end Erdos1052
