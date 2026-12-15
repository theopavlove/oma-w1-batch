import OMAReductions.R_oeis_a095017_R1
import Mathlib.Tactic.NormNum.Prime

theorem OMA.solution : OMA.R_oeis_a095017_R1.H1 := by
  intro n h1 h2
  interval_cases n
  · refine ⟨3, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨17, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨41, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨71, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨137, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨269, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨521, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1031, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2081, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4127, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨8219, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨16451, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨32801, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨65537, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨131111, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨262151, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨524351, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1048889, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2097257, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4194581, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨8388617, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨16777289, ?_, ?_, ?_, ?_⟩ <;> norm_num
