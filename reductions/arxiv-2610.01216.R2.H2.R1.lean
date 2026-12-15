import OMAReductions.R_arxiv_2610_01216_R2

-- Reduction arxiv-2610.01216.R2.H2.R1 of step arxiv-2610.01216.R2.H2
-- Credit: @theopavlove

/-!
Splits the residual Morley-NoReflection claim after square grids and consecutive
rectangles: finite dihedral range 6..200 versus the infinite tail n > 200.
Excluded index families match the parent reduction (q^2-1 for q >= 8, and
q*(q+1)-1).
-/

namespace OMA.R_arxiv_2610_01216_R2_H2_R1

open OMA.S_arxiv_2610_01216

/-- Finite residual range proved in Tran arXiv:2610.01216 by dihedral examples. -/
def H1 : Prop :=
  ∀ n : ℕ, 6 ≤ n → n ≤ 200 →
    (∀ q : ℕ, 8 ≤ q → n ≠ q ^ 2 - 1) →
    (∀ q : ℕ, n ≠ q * (q + 1) - 1) →
    ∃ K : ShapeMatrix n, HasRegularMorley K ∧ NoReflection K

/-- Infinite tail beyond the paper's explicit computer-assisted range. -/
def H2 : Prop :=
  ∀ n : ℕ, 200 < n →
    (∀ q : ℕ, 8 ≤ q → n ≠ q ^ 2 - 1) →
    (∀ q : ℕ, n ≠ q * (q + 1) - 1) →
    ∃ K : ShapeMatrix n, HasRegularMorley K ∧ NoReflection K

theorem main : H1 → H2 → OMA.R_arxiv_2610_01216_R2.H2 := by
  intro hFin hTail n hn hSq hRect
  by_cases hBound : n ≤ 200
  · exact hFin n hn hBound hSq hRect
  · exact hTail n (lt_of_not_ge hBound) hSq hRect

end OMA.R_arxiv_2610_01216_R2_H2_R1
