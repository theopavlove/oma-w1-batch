import OMAStatements.S_oeis_a375889

-- Reduction oeis-a375889.R1. Credit: @theopavlove
-- The target has two halves: a n is positive for every n, and a is a bijection from the natural
-- numbers onto the positive integers (injectivity together with the range identity). Positivity is a
-- pointwise sign statement, the bijection claim is about pairs of indices and about which values are
-- hit; neither implies the other, and they are proved by different invariants of the construction.

namespace OMA.R_oeis_a375889_R1

open OMA.S_oeis_a375889

def H1 : Prop := (∀ n, 0 < a n)

def H2 : Prop := Function.Injective a ∧ ∀ m, 0 < m → ∃ n, a n = m

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a375889.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a375889_R1
