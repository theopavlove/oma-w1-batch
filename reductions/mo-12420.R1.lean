import OMAStatements.S_mo_12420

-- Reduction mo-12420.R1. Credit: @theopavlove
-- The target is a conjunction: (∃ C : ℝ, 1 ≤ C ∧ AsymptoticallyNondistortable C) ∧ (∀ ε : ℝ, 0 < ε → AsymptoticallyNondistortable (1 + ε))
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_12420_R1

open OMA.S_mo_12420

def H1 : Prop := (∃ C : ℝ, 1 ≤ C ∧ AsymptoticallyNondistortable C)

def H2 : Prop := (∀ ε : ℝ, 0 < ε → AsymptoticallyNondistortable (1 + ε))

theorem main : H1 → H2 → type_of% @OMA.S_mo_12420.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_12420_R1
