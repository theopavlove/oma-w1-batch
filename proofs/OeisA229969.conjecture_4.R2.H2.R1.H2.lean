import OMAReductions.R_OeisA229969_conjecture_4_R2_H2_R1
import Mathlib

namespace OMA.Sol_OeisA229969_conjecture_4_R2_H2_R1_H2


set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C801 : ∀ n : ℕ, 801 ≤ n → n ≤ 1300 → n % 5 = 3 → 
    ∃ y : ℕ, 0 < y ∧ y < n - 6 ∧ (2 * y + 1).Prime ∧ (12 * y * (n - 6 - y) - 1).Prime ∧ (12 * y * (n - 6 - y) + 1).Prime := by
  intro n h1 h2 x0
  interval_cases n
  all_goals (try exact absurd x0 (by decide))
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨125, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨200, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨30, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨81, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨116, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨15, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨30, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨36, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨56, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨35, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨30, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨41, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨35, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨116, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨21, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨56, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨20, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨95, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨191, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨165, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨165, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨105, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨26, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨35, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨51, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨90, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨146, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨41, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨120, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨65, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨50, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨5, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨11, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨326, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨15, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨15, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨146, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨251, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨20, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨270, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨86, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨21, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨6, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨51, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨21, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨2, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨21, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

end OMA.Sol_OeisA229969_conjecture_4_R2_H2_R1_H2

open OMA.Sol_OeisA229969_conjecture_4_R2_H2_R1_H2 in
theorem OMA.solution : OMA.R_OeisA229969_conjecture_4_R2_H2_R1.H2 := by
  intro n h1 h2 x0
  exact C801 n (by omega) h2 x0
