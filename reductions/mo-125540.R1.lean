import OMAStatements.S_mo_125540

-- Reduction mo-125540.R1. Credit: @theopavlove
-- The target is the conjunction of the three questions of the MathOverflow post about thick sets:
-- the first asks for the structure of the family of sets that are thick but not small, the second
-- and third are separate consequences asked about that family. Each of the three is a closed
-- proposition (a named def in the formal statement), and none of them is proved inside another, so
-- the difficulty is moved by taking them one at a time.

namespace OMA.R_mo_125540_R1

open OMA.S_mo_125540

def H1 : Prop := FirstQuestion

def H2 : Prop := SecondQuestion ∧ ThirdQuestion

theorem main : H1 → H2 → type_of% @OMA.S_mo_125540.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_125540_R1
