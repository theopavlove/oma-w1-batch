import OMAStatements.S_oeis_a077982

-- Reduction oeis-a077982.R1. Credit: @theopavlove
-- The target is a pair of bounds on the sequence a, one for even indices and one for odd indices.
-- The index sets are disjoint, so neither half implies the other, and the bounds themselves are
-- different (4 on the even indices, 5 on the odd ones), which is what the entry records. Splitting
-- them separates the two parity classes of the recurrence.

namespace OMA.R_oeis_a077982_R1

open OMA.S_oeis_a077982

def H1 : Prop := (∀ n : ℕ, Even n → a n ≤ 4)

def H2 : Prop := (∀ n : ℕ, Odd n → a n ≤ 5)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a077982.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a077982_R1
