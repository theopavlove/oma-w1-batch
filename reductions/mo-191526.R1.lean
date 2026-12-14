import OMAStatements.S_mo_191526

-- Reduction mo-191526.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ F : Finset (Finset (Fin 49)), TwoIntersecting 49 13 1 4 F → F.card < 196) ∧ (∀ F : Finset (Finset (Fin 2...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_191526_R1

open OMA.S_mo_191526

def H1 : Prop := (∀ F : Finset (Finset (Fin 49)), TwoIntersecting 49 13 1 4 F → F.card < 196)

def H2 : Prop := (∀ F : Finset (Finset (Fin 21)), TwoIntersecting 21 13 7 9 F → F.card < 105)

theorem main : H1 → H2 → type_of% @OMA.S_mo_191526.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_191526_R1
