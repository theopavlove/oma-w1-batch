import OMAStatements.S_oeis_a274189

-- Reduction oeis-a274189.R1. Credit: @theopavlove
-- The target is the conjecture of A274189: exactly 7838315 terms up to 15702604, and every even
-- number above 15702604 is a term. The two halves are independent: the first is a finite
-- computation (an exact count in a bounded range, checkable by enumeration), the second is an
-- infinitude statement beyond that range, which no finite computation can settle. Splitting them
-- isolates the finite count from the open tail.

namespace OMA.R_oeis_a274189_R1

open OMA.S_oeis_a274189

def H1 : Prop := Set.ncard {m : ℕ | spec m ∧ m ≤ 15702604} = 7838315

def H2 : Prop := {m : ℕ | 15702604 < m ∧ spec m} = {m : ℕ | Even m ∧ 15702604 < m}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a274189.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a274189_R1
