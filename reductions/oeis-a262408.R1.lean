import OMAStatements.S_oeis_a262408

-- Reduction oeis-a262408.R1. Credit: @theopavlove
-- The target says that the predicate R holds for infinitely many positive m and fails for
-- infinitely many positive m. The two halves are independent: an infinite family of witnesses for
-- R and an infinite family of counterexamples to R are different objects, and neither follows from
-- the other. Splitting them separates the positive construction from the negative one.

namespace OMA.R_oeis_a262408_R1

open OMA.S_oeis_a262408

def H1 : Prop := Set.Infinite {m : ℕ | 0 < m ∧ R m}

def H2 : Prop := Set.Infinite {m : ℕ | 0 < m ∧ ¬ R m}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a262408.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a262408_R1
