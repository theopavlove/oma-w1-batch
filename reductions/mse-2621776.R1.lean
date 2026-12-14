import OMAStatements.S_mse_2621776

-- Reduction mse-2621776.R1 of the parity question for a(n) = floor(e^n).
-- Credit: @theopavlove
-- The target asks that both {n | a n odd} and {n | a n even} are infinite. These are two separate
-- statements about the fractional parts of e^n: an odd value of floor(e^n) and an even one come
-- from different positions of {e^n} relative to the integers, and a proof of one gives nothing
-- about the other. Splitting them is where the difficulty moves: each half is an independent
-- statement about the distribution of e^n modulo 2, and the two together are the whole target.

namespace OMA.R_mse_2621776_R1

open OMA.S_mse_2621776

def H1 : Prop := {n : ℕ | Odd (a n)}.Infinite

def H2 : Prop := {n : ℕ | Even (a n)}.Infinite

theorem main : H1 → H2 → type_of% @OMA.S_mse_2621776.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mse_2621776_R1
