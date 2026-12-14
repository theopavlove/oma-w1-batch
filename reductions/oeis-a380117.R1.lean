import OMAStatements.S_oeis_a380117

-- Reduction oeis-a380117.R1. Credit: @theopavlove
-- The target says that the sequence a takes positive values at infinitely many positive indices
-- and negative values at infinitely many positive indices. The two halves concern disjoint sets of
-- indices, so no proof of one can supply the other: the positive half is a statement about the
-- sign pattern above zero, the negative half about the sign pattern below zero.

namespace OMA.R_oeis_a380117_R1

open OMA.S_oeis_a380117

def H1 : Prop := Set.Infinite {n : ℕ | 1 ≤ n ∧ 0 < a n}

def H2 : Prop := Set.Infinite {n : ℕ | 1 ≤ n ∧ a n < 0}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a380117.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a380117_R1
