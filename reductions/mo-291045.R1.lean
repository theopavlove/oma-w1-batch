import OMAStatements.S_mo_291045

-- Reduction mo-291045.R1. Credit: @theopavlove
-- The target is a conjunction: (∃ p : MvPolynomial (Fin (2 + 9)) ℤ, DescribesDivisorSum p) ∧ (∃ p : MvPolynomial (Fin (2 + 58)) ℤ, p.total...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_291045_R1

open OMA.S_mo_291045

def H1 : Prop := (∃ p : MvPolynomial (Fin (2 + 9)) ℤ, DescribesDivisorSum p)

def H2 : Prop := (∃ p : MvPolynomial (Fin (2 + 58)) ℤ, p.totalDegree ≤ 8 ∧ DescribesDivisorSum p)

theorem main : H1 → H2 → type_of% @OMA.S_mo_291045.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_291045_R1
