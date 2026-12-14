import OMAStatements.S_oeis_a054272

-- Reduction oeis-a054272.R1 of A054272: Number of primes in the interval [prime(n), prime(n)^2].
-- Credit: @theopavlove
-- The target is the conjunction of the two conjectures collected in OEIS A054272
-- (Carlos Rivera, Prime Puzzles, conjecture 26), for the calendar-like p x p array holding
-- 1, ..., p^2 in row-major order.
-- Aguilar's conjecture says that every row and every column of that array contains a prime;
-- Haga's conjecture says that the primes of the array can be chosen one per row and one per
-- column, i.e. that they form a permutation matrix. Neither implies the other: Aguilar allows
-- different primes to share a column, Haga demands exactly p primes with distinct columns
-- (and it implies Aguilar's row half, but not its column half). They are attacked by different
-- means: row-wise prime existence in short intervals for Aguilar, a Hall-type matching (or a
-- permanent/determinant argument) for Haga.

namespace OMA.R_oeis_a054272_R1

def H1 : Prop := OMA.S_oeis_a054272.aguilarConjecture

def H2 : Prop := OMA.S_oeis_a054272.hagaConjecture

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a054272.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a054272_R1
