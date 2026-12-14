import OMAStatements.S_oeis_a329333

-- Reduction oeis-a329333.R1. Credit: @theopavlove
-- The target is the pair of permutation claims attached to A329333: that the greedy sequence is a
-- bijection of the nonnegative integers, and that its positive part is a bijection of the positive
-- integers. The second is not a consequence of the first (a bijection of the nonnegative integers
-- can miss a positive value and hit a negative one, which is exactly what the second half
-- excludes), and the two are proved against different index sets, so they are a genuine split.

namespace OMA.R_oeis_a329333_R1

open OMA.S_oeis_a329333

def H1 : Prop := Set.BijOn a Set.univ Set.univ

def H2 : Prop := Set.BijOn a {n : ℕ | 1 ≤ n} {m : ℕ | 1 ≤ m}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a329333.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a329333_R1
