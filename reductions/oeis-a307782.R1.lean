import OMAStatements.S_oeis_a307782

-- Reduction oeis-a307782.R1. Credit: @theopavlove
-- The target says that the set of k which are even and have their least prime q with k - q prime
-- satisfying k < q^3 is finite, and that it has exactly 104809 elements. Finiteness and the exact
-- count are independent: finiteness follows from a bound (the condition k < q^3 with q near
-- sqrt(2k) forces k to lie below an explicit threshold), while the count is a finite enumeration
-- inside that threshold, which no argument about the threshold itself can supply.

namespace OMA.R_oeis_a307782_R1

open OMA.S_oeis_a307782

def H1 : Prop := {k : ℕ | IsTerm k}.Finite

def H2 : Prop := {k : ℕ | IsTerm k}.ncard = 104809

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a307782.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a307782_R1
