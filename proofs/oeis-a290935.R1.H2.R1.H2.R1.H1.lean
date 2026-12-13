import OMAReductions.R_oeis_a290935_R1_H2_R1_H2_R1

-- Step oeis-a290935.R1.H2.R1.H2.R1.H1: hypothesis H1 of reduction oeis-a290935.R1.H2.R1.H2.R1
-- Credit: @theopavlove
-- The reduction file discharges this finite range itself: H1_holds proves H1 for
-- 400 < n <= 420 by an explicit four-square witness for each of the 20 values of n.
-- So the step is that lemma, cited from the merged module.

theorem OMA.solution : OMA.R_oeis_a290935_R1_H2_R1_H2_R1.H1 :=
  OMA.R_oeis_a290935_R1_H2_R1_H2_R1.H1_holds
