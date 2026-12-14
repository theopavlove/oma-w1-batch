import OMAStatements.S_mo_112527

-- Reduction mo-112527.R1. Credit: @theopavlove
-- The target is a conjunction: AlgorithmicallyDecidable (fun t => ∀ x : ℤ, {y | SameOrbit t x y}.Finite) ∧ AlgorithmicallyDecidable (fun t...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_112527_R1

open OMA.S_mo_112527

def H1 : Prop := AlgorithmicallyDecidable (fun t => ∀ x : ℤ, {y | SameOrbit t x y}.Finite)

def H2 : Prop := AlgorithmicallyDecidable (fun t => ∀ x y : ℤ, 0 ≤ x → 0 ≤ y → InSupport t x → InSupport t y → SameOrbit t x y)

theorem main : H1 → H2 → type_of% @OMA.S_mo_112527.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_112527_R1
