import OMAStatements.S_oeis_a271861

-- Reduction oeis-a271861.R1. Credit: @theopavlove
-- The target is that the sequence built by successive reversals is a permutation of the positive
-- integers, stated as injectivity plus the range identity. The two halves are independent (an
-- injective sequence can omit values, a surjective one can repeat them) and they need different
-- invariants: injectivity is preserved step by step by the reversal construction, while the range
-- statement is about every positive integer eventually appearing at some position.

namespace OMA.R_oeis_a271861_R1

open OMA.S_oeis_a271861

def H1 : Prop := Function.Injective term

def H2 : Prop := Set.range term = {k : ℕ | 0 < k}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a271861.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_oeis_a271861_R1
