import OMAStatements.S_oeis_a229500

-- Reduction oeis-a229500.R1. Credit: @theopavlove
-- The target says that the sequence of first differences of prime twins is infinite, and that only
-- finitely many k have 3^(2^k) + 2 prime. The first is an infinitude statement about a class of
-- numbers, the second a finiteness statement about the opposite direction of growth; they are
-- independent (the second is about the k-indexed tower, not about the sequence of the first), and
-- splitting them separates a construction from an explicit stopping argument.

namespace OMA.R_oeis_a229500_R1

open OMA.S_oeis_a229500

def H1 : Prop := Set.Infinite {n : ℕ | InSeq n}

def H2 : Prop := Set.Finite {k : ℕ | (3 ^ 2 ^ k + 2).Prime}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a229500.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a229500_R1
