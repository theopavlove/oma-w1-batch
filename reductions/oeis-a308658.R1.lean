import OMAStatements.S_oeis_a308658

-- Reduction oeis-a308658.R1. Credit: @theopavlove
-- The target is a conjunction: Set.Finite {n : ℕ | A n 1 = 0} ∧ ∀ n k : ℕ, 1 < k → 0 < A n k
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_oeis_a308658_R1

open OMA.S_oeis_a308658

def H1 : Prop := Set.Finite {n : ℕ | A n 1 = 0}

def H2 : Prop := ∀ n k : ℕ, 1 < k → 0 < A n k

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a308658.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a308658_R1
