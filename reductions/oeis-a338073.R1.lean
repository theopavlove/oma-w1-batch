import OMAStatements.S_oeis_a338073

-- Reduction oeis-a338073.R1. Credit: @theopavlove
-- The target is the conjecture that A338073 is a permutation of the positive integers other than 3.
-- It splits into the two halves that a permutation claim always has: injectivity, which is a
-- statement about pairs of indices, and the range identity, which is a statement about which values
-- occur. Neither implies the other (an injective sequence can skip values, a surjective one can
-- repeat them above 3), and they are proved by different arguments, so this is a genuine split.

namespace OMA.R_oeis_a338073_R1

open OMA.S_oeis_a338073

def H1 : Prop := Function.Injective a

def H2 : Prop := Set.range a = {m : ℕ | 0 < m ∧ m ≠ 3}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a338073.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a338073_R1
