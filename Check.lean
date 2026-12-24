import Mathlib
import Solution

-- Statement copied verbatim from Challenge.lean (Mathlib only), under a new name:
theorem restated_challenge :
    ∀ ε : ℝ, 0 < ε → ε < 1 →
      ∃ C : ℝ, 0 < C ∧ ∀ A : Finset ℤ,
        C * Real.rpow (A.card : ℝ) (2 - ε) ≤
          max (((A ×ˢ A).image (fun z => z.1 + z.2)).card : ℝ)
              (((A ×ˢ A).image (fun z => z.1 * z.2)).card : ℝ) :=
  Erdos52Registry.integer_sum_product

-- Statement copied from google-deepmind/formal-conjectures (ErdosProblems/52.lean):
open scoped Pointwise in
theorem restated_formal_conjectures :
    ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ C : ℝ, 0 < C ∧ ∀ A : Finset ℤ,
      (max (A + A).card (A * A).card : ℝ) ≥ C * (A.card : ℝ) ^ (2 - ε) :=
  Erdos52.erdos_52

#print axioms restated_challenge
#print axioms restated_formal_conjectures
