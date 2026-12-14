import OMAStatements.S_mo_289562

-- Reduction mo-289562.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ (R : Type) [Ring R] [IsNoetherianRing R] [IsNoetherianRing Rᵐᵒᵖ] (n : ℕ), leftGlobalDim R ≤ (n : ℕ∞) → H...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_289562_R1

open OMA.S_mo_289562

def H1 : Prop := (∀ (R : Type) [Ring R] [IsNoetherianRing R] [IsNoetherianRing Rᵐᵒᵖ] (n : ℕ), leftGlobalDim R ≤ (n : ℕ∞) → HasKrullDevLe n (Set.univ : Set (Submodule R R)))

def H2 : Prop := (∀ (R : Type) [Ring R] [IsNoetherianRing R] [IsNoetherianRing Rᵐᵒᵖ], leftGlobalDim R = ⨆ (S : Type) (_ : AddCommGroup S) (_ : Module R S) (_ : IsSimpleModule R S), projDim R (ModuleCat.of R S))

theorem main : H1 → H2 → type_of% @OMA.S_mo_289562.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_289562_R1
