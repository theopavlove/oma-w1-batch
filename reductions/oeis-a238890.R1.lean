import OMAStatements.S_oeis_a238890

-- Reduction oeis-a238890.R1. Credit: @theopavlove
-- The target says that countPrimeDifferences is positive at every positive index, and that it is
-- never 1 beyond 28. The two are independent: positivity is a lower bound valid everywhere, the
-- exclusion of the value 1 is a statement about a gap in the image, and the second can hold while
-- the first fails at some index (and conversely). They need different arguments, an existence of a
-- prime in an interval versus a structural obstruction to the count being exactly 1.

namespace OMA.R_oeis_a238890_R1

open OMA.S_oeis_a238890

def H1 : Prop := (∀ n : ℕ, 0 < n → 0 < countPrimeDifferences n)

def H2 : Prop := (∀ n : ℕ, 28 < n → countPrimeDifferences n ≠ 1)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a238890.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a238890_R1
