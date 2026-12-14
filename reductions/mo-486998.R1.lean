import OMAStatements.S_mo_486998

-- Reduction mo-486998.R1 of Rational functions over Q with rational critical points
-- Credit: @theopavlove
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.

namespace OMA.R_mo_486998_R1

open Polynomial

/-- Base case, n = 1. Satisfied by g = X, h = 1: then g' h - g h' = 1, of degree 0 = 2 * 1 - 2,
separable, with no roots in Q. -/
def H1 : Prop :=
  ∃ g h : ℚ[X], IsCoprime g h ∧ h ≠ 0 ∧
    max g.natDegree h.natDegree = 1 ∧
    (derivative g * h - g * derivative h).natDegree = 2 * 1 - 2 ∧
    (derivative g * h - g * derivative h).Separable ∧
    (derivative g * h - g * derivative h).roots.card =
      (derivative g * h - g * derivative h).natDegree

/-- Induction step: a degree n solution produces a degree n + 1 solution. This is the whole
content of the problem; with H1 it gives every n by induction. -/
def H2 : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∃ g h : ℚ[X], IsCoprime g h ∧ h ≠ 0 ∧
      max g.natDegree h.natDegree = n ∧
      (derivative g * h - g * derivative h).natDegree = 2 * n - 2 ∧
      (derivative g * h - g * derivative h).Separable ∧
      (derivative g * h - g * derivative h).roots.card =
        (derivative g * h - g * derivative h).natDegree) →
    (∃ g h : ℚ[X], IsCoprime g h ∧ h ≠ 0 ∧
      max g.natDegree h.natDegree = n + 1 ∧
      (derivative g * h - g * derivative h).natDegree = 2 * (n + 1) - 2 ∧
      (derivative g * h - g * derivative h).Separable ∧
      (derivative g * h - g * derivative h).roots.card =
        (derivative g * h - g * derivative h).natDegree)

theorem main : H1 → H2 → type_of% @OMA.S_mo_486998.main := by
  rintro h1 h2 n hn
  induction n, hn using Nat.le_induction with
  | base => exact h1
  | succ k hk ih => exact h2 k hk ih

end OMA.R_mo_486998_R1
