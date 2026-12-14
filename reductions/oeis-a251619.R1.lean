import OMAStatements.S_oeis_a251619

-- Reduction oeis-a251619.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n : ℕ, 2 < n → a n = 2 ∨ a n = 3) ∧ (∀ n : ℕ, 25 < n → a n = 2)
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_oeis_a251619_R1

open OMA.S_oeis_a251619

def H1 : Prop := (∀ n : ℕ, 2 < n → a n = 2 ∨ a n = 3)

def H2 : Prop := (∀ n : ℕ, 25 < n → a n = 2)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a251619.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a251619_R1
