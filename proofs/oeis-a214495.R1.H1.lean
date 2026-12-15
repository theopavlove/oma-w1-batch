import OMAReductions.R_oeis_a214495_R1

/-!
# Proof of `oeis-a214495.R1.H1`: finite twin-prime witnesses for `1 ≤ n ≤ 8`

For each `n ∈ {1, ..., 8}`, we exhibit an explicit positive integer `k` such that
`(3^n - k) * 3^n - 1` and `(3^n - k) * 3^n + 1` are both prime:
`k = 1, 1, 11, 19, 7, 1, 23, 31` respectively.
-/

theorem OMA.solution : OMA.R_oeis_a214495_R1.H1 := by
  intro n hn hpos
  interval_cases n
  · refine ⟨1, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨19, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨7, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨23, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨31, ?_, ?_, ?_⟩ <;> norm_num
