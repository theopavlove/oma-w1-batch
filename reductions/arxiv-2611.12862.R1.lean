import OMAStatements.S_arxiv_2611_12862

-- Reduction arxiv-2611.12862.R1 (Theorems 1.1 to 1.3, global regularity with odd viscosity on the
-- cubic three-torus). Credit: @theopavlove
-- The target is the conjunction of five independent claims of the paper: the uniform threshold,
-- the fixed force bound, the large force bound, the unforced ball, and the forced rectangles. The
-- first is the common hypothesis-type statement (the solution map is well defined and continuous up
-- to a uniform time), the other four are separate regularity statements for the four forcing
-- regimes. Each is stated and proved on its own in the source, so splitting them is where the
-- difficulty moves; in particular the unforced ball and the forced rectangles are different energy
-- estimates.

namespace OMA.R_arxiv_2611_12862_R1

open OMA.S_arxiv_2611_12862

def H1 : Prop := UniformThreshold

def H2 : Prop := FixedForceBound ∧ LargeForceBound ∧ UnforcedBall ∧ ForcedRectangles

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2611_12862.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2611_12862_R1
