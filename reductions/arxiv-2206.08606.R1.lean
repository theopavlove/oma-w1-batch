import OMAStatements.S_arxiv_2206_08606

-- Reduction arxiv-2206.08606.R1. Credit: @theopavlove
-- The target is a conjunction: SpanStabilizesBeyondBoundary ∧ (∀ (k : ℕ), 0 < k → ∀ (n : Fin k → ℕ), (∀ i, 0 < n i) → HoldsGenerically (fu...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_arxiv_2206_08606_R1

open OMA.S_arxiv_2206_08606

def H1 : Prop := SpanStabilizesBeyondBoundary

def H2 : Prop := (∀ (k : ℕ), 0 < k → ∀ (n : Fin k → ℕ), (∀ i, 0 < n i) → HoldsGenerically (fun T : Tensor n => T ∈ singularSpan T))

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2206_08606.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2206_08606_R1
