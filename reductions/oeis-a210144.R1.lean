import OMAStatements.S_oeis_a210144

-- Reduction oeis-a210144.R1. Credit: @theopavlove
-- The target says that a n is prime for every n >= 1 and that a n < n^2 for every n > 1. Primality
-- is a property of each value, the size bound is a comparison with the index, and neither implies
-- the other (a sequence of primes can grow faster than n^2, and a sequence bounded by n^2 can be
-- composite). They are proved by different inductions, so this split separates the arithmetic
-- property from the growth bound.

namespace OMA.R_oeis_a210144_R1

open OMA.S_oeis_a210144

def H1 : Prop := (∀ n : ℕ, 1 ≤ n → (a n).Prime)

def H2 : Prop := (∀ n : ℕ, 1 < n → a n < n ^ 2)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a210144.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a210144_R1
