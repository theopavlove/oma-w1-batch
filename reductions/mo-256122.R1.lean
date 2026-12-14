import OMAStatements.S_mo_256122

-- Reduction mo-256122.R1. Credit: @theopavlove
-- The target is the pair of non-existence results about Euler bricks of dimension 4 and dimension
-- 10. The two are independent statements about different arities: a coincidence of the 4-dimensional
-- search says nothing about the 10-dimensional one, and the sources prove them separately (the
-- dimension 10 case is a different reduction of the system). Splitting them lets each be attacked
-- with the search bound that fits its dimension.

namespace OMA.R_mo_256122_R1

open OMA.S_mo_256122

def H1 : Prop := (¬ ∃ a : Fin 4 → ℕ, IsEulerBrick 4 a)

def H2 : Prop := (¬ ∃ a : Fin 10 → ℕ, IsEulerBrick 10 a)

theorem main : H1 → H2 → type_of% @OMA.S_mo_256122.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_256122_R1
