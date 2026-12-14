import OMAStatements.S_oeis_a253179

-- Reduction oeis-a253179.R1. Credit: @theopavlove
-- The target says that the sequence S takes positive values infinitely often and negative values
-- infinitely often (both in the strong form: above every bound N). The two halves are independent:
-- one is an infinitude statement about the positive part, the other about the negative part, and
-- neither follows from the other. They are also proved by different means, since a positive value
-- above N and a negative value above N are different witnesses.

namespace OMA.R_oeis_a253179_R1

open OMA.S_oeis_a253179

def H1 : Prop := (∀ N : ℕ, ∃ m > N, 0 < S m)

def H2 : Prop := (∀ N : ℕ, ∃ m > N, S m < 0)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a253179.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a253179_R1
