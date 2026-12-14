import OMAStatements.S_mo_277969

-- Reduction mo-277969.R1. Credit: @theopavlove
-- The target has two halves: the series of n!/n^n converges, and its sum is irrational. They are
-- logically independent (a convergent series can have a rational sum and an irrational number can be
-- the sum of a divergent series), and they are proved by different tools: convergence by the ratio or
-- root test on n!/n^n, irrationality by a tail/congruence argument on the factorial denominator. This
-- split separates the analytic half from the arithmetic one.

namespace OMA.R_mo_277969_R1

open OMA.S_mo_277969

def H1 : Prop := Summable term

def H2 : Prop := Irrational (∑' n : ℕ, term n)

theorem main : H1 → H2 → type_of% @OMA.S_mo_277969.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_277969_R1
