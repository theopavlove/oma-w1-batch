import OMAStatements.S_oeis_a275022

-- Reduction oeis-a275022.R1. Credit: @theopavlove
-- The target says that the set of terms is infinite and that the sum of 1/p over the terms converges.
-- The two halves are independent: an infinite set of primes can carry a divergent reciprocal sum
-- (all primes do), and a convergent reciprocal sum says nothing about the size of the set beyond its
-- own summability. Splitting them separates the counting side from the analytic side.

namespace OMA.R_oeis_a275022_R1

open OMA.S_oeis_a275022

def H1 : Prop := Set.Infinite terms

def H2 : Prop := Summable (terms.indicator fun p : ℕ => (1 : ℝ) / p)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a275022.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a275022_R1
