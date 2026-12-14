import OMAStatements.S_arxiv_2409_11841

-- Reduction arxiv-2409.11841.R1
-- The target is a conjunction of two dimension-specific assertions: total disconnectedness of
-- the support in dimension three (non-critical), and a non-trivial connected component in
-- dimension two (the critical case). They are logically independent, so each is a goal of its own.

namespace OMA.R_arxiv_2409_11841_R1

open MeasureTheory OMA.S_arxiv_2409_11841

def H1 : Prop :=
  ∀ (rate : ℝ) (P : Measure (FiniteMeasure (Vec 3))) [IsProbabilityMeasure P],
    0 < rate → FixedTimeLaw rate P →
      ∀ᵐ m ∂P, IsTotallyDisconnected m.toMeasure.support

def H2 : Prop :=
  ∀ (rate : ℝ) (P : Measure (FiniteMeasure (Vec 2))) [IsProbabilityMeasure P],
    0 < rate → FixedTimeLaw rate P →
      ∀ᵐ m ∂P, m.toMeasure ≠ 0 → ¬ IsTotallyDisconnected m.toMeasure.support

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2409_11841.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2409_11841_R1
