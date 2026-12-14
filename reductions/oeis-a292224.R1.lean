import OMAStatements.S_oeis_a292224

-- Reduction oeis-a292224.R1. Credit: @theopavlove
-- The target is the conjunction of two prime-cluster infinitude statements: infinitely many
-- p with p, p+2, p+6 all prime, and infinitely many p with p, p+4, p+6 all prime. These are the
-- two admissible prime triples (0,2,6) and (0,4,6); they are independent statements of the same
-- shape as the twin prime conjecture, and the standard heuristic predicts different constants for
-- them. A proof of either one says nothing about the other, so this is a genuine split.

namespace OMA.R_oeis_a292224_R1

def H1 : Prop := Set.Infinite {p : ℕ | p.Prime ∧ (p + 2).Prime ∧ (p + 6).Prime}

def H2 : Prop := Set.Infinite {p : ℕ | p.Prime ∧ (p + 4).Prime ∧ (p + 6).Prime}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a292224.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a292224_R1
