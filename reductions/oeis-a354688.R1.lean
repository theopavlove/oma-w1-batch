import OMAStatements.S_oeis_a354688

-- Reduction oeis-a354688.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n, 0 < a n) ∧ Function.Injective a ∧ ∀ m, 0 < m → ∃ n, a n = m
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_oeis_a354688_R1

open OMA.S_oeis_a354688

def H1 : Prop := (∀ n, 0 < a n)

def H2 : Prop := Function.Injective a ∧ ∀ m, 0 < m → ∃ n, a n = m

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a354688.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a354688_R1
