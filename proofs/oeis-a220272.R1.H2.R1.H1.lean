import OMAReductions.R_oeis_a220272_R1_H2_R1

-- Step oeis-a220272.R1.H2.R1.H1: the reduction itself proves H1 (theorem H1_holds,
-- reductions/oeis-a220272.R1.H2.R1.lean line 663), so the step is its definition.

theorem OMA.solution : OMA.R_oeis_a220272_R1_H2_R1.H1 :=
  OMA.R_oeis_a220272_R1_H2_R1.H1_holds
