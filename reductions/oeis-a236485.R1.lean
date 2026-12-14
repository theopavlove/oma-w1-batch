import OMAStatements.S_oeis_a236485

-- Reduction oeis-a236485.R1. Credit: @theopavlove
-- The target says that the set of p with property T is finite and that every such p is recovered from
-- the least factor of 2^p - 1 by the map gpf (. - 1). Finiteness is a statement about how many p
-- there are; the identity is a statement about each member. Neither implies the other, and the two
-- are proved differently: finiteness from a growth or congruence bound, the identity by a case check
-- on the members below the bound.

namespace OMA.R_oeis_a236485_R1

open OMA.S_oeis_a236485

def H1 : Prop := Set.Finite {p : ℕ | T p}

def H2 : Prop := ∀ p : ℕ, T p → gpf ((2 ^ p - 1).minFac - 1) = p

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a236485.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a236485_R1
