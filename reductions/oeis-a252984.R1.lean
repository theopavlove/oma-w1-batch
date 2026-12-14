import OMAStatements.S_oeis_a252984

-- Reduction oeis-a252984.R1. Credit: @theopavlove
-- The target is a conjunction: Function.Injective a ∧ ∀ m : ℕ, 1 ≤ m → ∃ k : ℕ, a k = m
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_oeis_a252984_R1

open OMA.S_oeis_a252984

def H1 : Prop := Function.Injective a

def H2 : Prop := ∀ m : ℕ, 1 ≤ m → ∃ k : ℕ, a k = m

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a252984.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a252984_R1
