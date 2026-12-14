import OMAStatements.S_mo_275675

-- Reduction mo-275675.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n : ℕ, Finite (ConnectedComponents (Configuration n)) ∧ componentCount n = ∑ s : OrientationPattern n, N...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_275675_R1

open OMA.S_mo_275675

def H1 : Prop := (∀ n : ℕ, Finite (ConnectedComponents (Configuration n)) ∧ componentCount n = ∑ s : OrientationPattern n, Nat.card (ConnectedComponents (realization s)))

def H2 : Prop := (∀ (n : ℕ) (s : OrientationPattern n), n ≤ 9 → (realization s).Nonempty → IsPathConnected (realization s)) ∧ (componentCount 3 = 2 ∧ componentCount 4 = 14 ∧ componentCount 5 = 264 ∧ componentCount 6 = 11904 ∧ componentCount 7 = 1198560 ∧ componentCount 8 = 257847120 ∧ componentCount 9 = 114950747520) ∧ (∀ n : ℕ, 2 ≤ n → (1 + n.choose 2 + n * (n - 2) + 3 * n.choose 4) * labeledTypeCount n ≤ labeledTypeCount (n + 1)) ∧ (∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 3 ≤ n → |Real.log (componentCount n : ℝ) - 4 * (n : ℝ) * Real.log n| ≤ C * n)

theorem main : H1 → H2 → type_of% @OMA.S_mo_275675.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_275675_R1
