import OMAStatements.S_arxiv_1908_05879

-- Reduction arxiv-1908.05879.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.IsTree → (∃ W : Finset V, IsMResolving G W) → ∃ W : Finset...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_arxiv_1908_05879_R1

open OMA.S_arxiv_1908_05879

def H1 : Prop := (∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.IsTree → (∃ W : Finset V, IsMResolving G W) → ∃ W : Finset V, IsMResolving G W ∧ W.card + G.diam ≤ Fintype.card V + 1)

def H2 : Prop := (∃ (n : ℕ) (G : SimpleGraph (Fin n)), G.IsTree ∧ (∃ W : Finset (Fin n), IsMResolving G W) ∧ ∀ W : Finset (Fin n), IsMResolving G W → n + 1 ≤ W.card + G.diam)

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_1908_05879.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_1908_05879_R1
