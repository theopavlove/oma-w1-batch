import OMAReductions.R_oeis_a308691_R1

set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_oeis_a308691_R1.H2 := by
  intro k hk hk'
  interval_cases k <;> decide +kernel
