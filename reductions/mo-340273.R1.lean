import OMAStatements.S_mo_340273

-- Reduction mo-340273.R1. Credit: @theopavlove
-- The target asks for integral solutions of x^3 + y^3 + 2 z^3 = 148 and of x^3 + y^3 + 2 z^3 = 671.
-- The two are independent existence statements about different right-hand sides; a solution for one
-- says nothing about the other, and the searches differ in size and in the congruence obstructions
-- they meet. Splitting them separates the two Diophantine searches.

namespace OMA.R_mo_340273_R1

def H1 : Prop := (∃ x y z : ℤ, x ^ 3 + y ^ 3 + 2 * z ^ 3 = 148)

def H2 : Prop := (∃ x y z : ℤ, x ^ 3 + y ^ 3 + 2 * z ^ 3 = 671)

theorem main : H1 → H2 → type_of% @OMA.S_mo_340273.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_340273_R1
