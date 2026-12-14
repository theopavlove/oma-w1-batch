import OMAStatements.S_oeis_a282251

-- Reduction oeis-a282251.R1. Credit: @theopavlove
-- The target says that the set of n with property T is finite and that every such n satisfies the
-- explicit bound n < 2 * exp 8. The two halves are logically different: finiteness alone does not
-- give a bound, and a bound alone is a statement about the members of the set, not about how many
-- there are. The proof route is also different: finiteness from the growth of the sequence, the
-- bound from a case analysis of the members below the threshold.

namespace OMA.R_oeis_a282251_R1

open OMA.S_oeis_a282251

def H1 : Prop := Set.Finite {n : ℕ | T n}

def H2 : Prop := ∀ n : ℕ, T n → (n : ℝ) < 2 * Real.exp 8

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a282251.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a282251_R1
