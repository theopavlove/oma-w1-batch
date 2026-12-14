import OMAStatements.S_arxiv_2101_00763

-- Reduction arxiv-2101.00763.R1 of arXiv:2101.00763 (the bidisc Nehari problem and its dyadic
-- characterization). Credit: @theopavlove
-- The target is a conjunction of two independent theorems from the paper: the bidisc Nehari
-- theorem (a boundedness criterion for the Hankel-type form built from the coefficient kernel K)
-- and the dyadic characterization (the same boundedness read off the commutator matrix of the
-- symbol against the Haar system, with a product BMO bound). The first is an operator-theoretic
-- statement about Toeplitz/Hankel forms on the bidisc, the second a real-variable statement about
-- Haar coefficients. Neither is used in the proof of the other here: they are separate theorems
-- of the source, so splitting them lets each be formalized on its own.

namespace OMA.R_arxiv_2101_00763_R1

open OMA.S_arxiv_2101_00763

def H1 : Prop := BidiscNehari

def H2 : Prop := DyadicCharacterization

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2101_00763.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2101_00763_R1
