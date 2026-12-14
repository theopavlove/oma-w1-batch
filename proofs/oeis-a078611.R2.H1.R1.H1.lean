import OMAReductions.R_oeis_a078611_R2_H1_R1

namespace OMA.Sol_oeis_a078611_R2_H1_R1_H1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C301 : ∀ p : ℕ, 301 ≤ p → p ≤ 800 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C801 : ∀ p : ℕ, 801 ≤ p → p ≤ 1300 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨90, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨90, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨102, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C1301 : ∀ p : ℕ, 1301 ≤ p → p ≤ 1800 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨108, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨90, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨114, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C1801 : ∀ p : ℕ, 1801 ≤ p → p ≤ 2300 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨150, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨180, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C2301 : ∀ p : ℕ, 2301 ≤ p → p ≤ 2800 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨42, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨48, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨78, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨36, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨72, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨24, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨12, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨6, by norm_num, by norm_num, by norm_num, by norm_num⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C2801 : ∀ p : ℕ, 2801 ≤ p → p ≤ 3000 → p % 4 = 1 → p.Prime → 3 < p → 
    ∃ k : ℕ, 0 < k ∧ k < p ∧ (p - k).Prime ∧ (p + k).Prime := by
  intro p h1 h2 x0 x1 x2
  interval_cases p
  all_goals (try exact absurd x0 (by decide))
  all_goals (try norm_num at x1)
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨18, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨60, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨84, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨66, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨54, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨30, by norm_num, by norm_num, by norm_num, by norm_num⟩

end OMA.Sol_oeis_a078611_R2_H1_R1_H1

open OMA.Sol_oeis_a078611_R2_H1_R1_H1 in
theorem OMA.solution : OMA.R_oeis_a078611_R2_H1_R1.H1 := by
  intro p h1 h2 x0 x1 x2
  by_cases c301 : p ≤ 800
  · exact C301 p (by omega) c301 x0 x1 x2
  by_cases c801 : p ≤ 1300
  · exact C801 p (by omega) c801 x0 x1 x2
  by_cases c1301 : p ≤ 1800
  · exact C1301 p (by omega) c1301 x0 x1 x2
  by_cases c1801 : p ≤ 2300
  · exact C1801 p (by omega) c1801 x0 x1 x2
  by_cases c2301 : p ≤ 2800
  · exact C2301 p (by omega) c2301 x0 x1 x2
  exact C2801 p (by omega) h2 x0 x1 x2
