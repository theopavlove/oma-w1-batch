import OMAStatements.S_oeis_a291438

-- Reduction oeis-a291438.R1. Credit: @theopavlove
-- The target pairs two independent numerical claims of A291438: that 125050976086 is the least
-- positive even k with k * 3^m + 1 composite for every m, and that the value a(62525488043) is -1.
-- The first is a universal statement over k with a bounded search plus a covering-congruence
-- certificate for one k; the second is a single evaluation of the auxiliary sequence at a huge
-- index, which uses a primality test on 2 * n * 3^m + 1. Neither implies the other.

namespace OMA.R_oeis_a291438_R1

open OMA.S_oeis_a291438

def H1 : Prop := IsLeast {k : ℕ | 0 < k ∧ Even k ∧ ∀ m : ℕ, ¬ (k * 3 ^ m + 1).Prime} 125050976086

def H2 : Prop := a 62525488043 = -1

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a291438.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a291438_R1
