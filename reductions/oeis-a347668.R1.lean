import OMAStatements.S_oeis_a347668

-- Reduction oeis-a347668.R1. Credit: @theopavlove
-- The target has two halves: L (a n) is even for every n >= 11, and every even number greater than
-- 2 occurs as L (a n). The first is a parity statement about the whole tail, the second a
-- surjectivity statement onto the even numbers; a parity result gives no surjectivity and a
-- surjectivity result does not constrain the parity of the values outside its image. They are
-- proved by different arguments (a congruence in the recurrence versus a construction per even
-- value), so this is a genuine split.

namespace OMA.R_oeis_a347668_R1

open OMA.S_oeis_a347668

def H1 : Prop := (∀ n : ℕ, 11 ≤ n → Even (L (a n)))

def H2 : Prop := (∀ e : ℕ, Even e → 2 < e → ∃ n : ℕ, 1 ≤ n ∧ L (a n) = e)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a347668.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a347668_R1
