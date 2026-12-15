import OMAReductions.R_oeis_a205321_R1

/-!
# Step `oeis-a205321.R1.H1`

Explicit twin-prime witnesses `k = 0, 11, 1, 11, 4, 11, 13, 116, 34, 14, 241, 44` for
`n = 1, ..., 12`.
-/

theorem OMA.solution : OMA.R_oeis_a205321_R1.H1 := by
  intro n hhi hpos
  interval_cases n
  · refine ⟨0, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_⟩ <;> norm_num
  · refine ⟨4, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_⟩ <;> norm_num
  · refine ⟨13, ?_, ?_⟩ <;> norm_num
  · refine ⟨116, ?_, ?_⟩ <;> norm_num
  · refine ⟨34, ?_, ?_⟩ <;> norm_num
  · refine ⟨14, ?_, ?_⟩ <;> norm_num
  · refine ⟨241, ?_, ?_⟩ <;> norm_num
  · refine ⟨44, ?_, ?_⟩ <;> norm_num
