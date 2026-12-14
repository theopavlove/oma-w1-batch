import OMAStatements.S_arxiv_2303_15610

-- Reduction arxiv-2303.15610.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n : ℕ, 3 ≤ n → ∀ D : Drawing n, ∃ p : Equiv.Perm (Fin n), CrossingFree D (CycleEdges p)) ∧ (∀ (n : ℕ) (h...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_arxiv_2303_15610_R1

open OMA.S_arxiv_2303_15610

def H1 : Prop := (∀ n : ℕ, 3 ≤ n → ∀ D : Drawing n, ∃ p : Equiv.Perm (Fin n), CrossingFree D (CycleEdges p))

def H2 : Prop := (∀ (n : ℕ) (hn : 2 ≤ n) (D : Drawing n) (a b : Fin n), a ≠ b → ∃ p : Equiv.Perm (Fin n), p ⟨0, by omega⟩ = a ∧ p ⟨n - 1, by omega⟩ = b ∧ CrossingFree D (PathEdges p))

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2303_15610.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2303_15610_R1
