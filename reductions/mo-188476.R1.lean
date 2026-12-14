import OMAStatements.S_mo_188476

-- Reduction mo-188476.R1. Credit: @theopavlove
-- The target is a conjunction: (∃ A : Set ℝ, UniversallyMeasurable A ∧ ¬ HasBaireProperty A) ∧ (∃ A : Set ℝ, UniversallyMeasurable A ∧ ¬ U...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_188476_R1

open OMA.S_mo_188476

def H1 : Prop := (∃ A : Set ℝ, UniversallyMeasurable A ∧ ¬ HasBaireProperty A)

def H2 : Prop := (∃ A : Set ℝ, UniversallyMeasurable A ∧ ¬ UniversallyBaire A)

theorem main : H1 → H2 → type_of% @OMA.S_mo_188476.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_188476_R1
