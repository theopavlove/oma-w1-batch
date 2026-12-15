import OMAReductions.R_oeis_a240130_R1_H2_R1
import Mathlib

namespace OMA.Sol_oeis_a240130_R1_H2_R1_H3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C3501 : ∀ p : ℕ, 3501 ≤ p → p ≤ 4000 → p.Prime → 
    ∃ k : ℕ, (p ^ 2 + k ^ 2).Prime := by
  intro p h1 h2 x0
  interval_cases p
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨26, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨50, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨14, by norm_num⟩
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨48, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨58, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨36, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨26, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨40, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · exact ⟨14, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C4001 : ∀ p : ℕ, 4001 ≤ p → p ≤ 4500 → p.Prime → 
    ∃ k : ℕ, (p ^ 2 + k ^ 2).Prime := by
  intro p h1 h2 x0
  interval_cases p
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨14, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨32, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C4501 : ∀ p : ℕ, 4501 ≤ p → p ≤ 5000 → p.Prime → 
    ∃ k : ℕ, (p ^ 2 + k ^ 2).Prime := by
  intro p h1 h2 x0
  interval_cases p
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨50, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · exact ⟨14, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨20, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · exact ⟨28, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num⟩
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num⟩
  · norm_num at x0
  · exact ⟨4, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨14, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num⟩
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨26, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨2, by norm_num⟩
  · norm_num at x0
  · exact ⟨26, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨8, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num⟩
  · norm_num at x0

end OMA.Sol_oeis_a240130_R1_H2_R1_H3

open OMA.Sol_oeis_a240130_R1_H2_R1_H3 in
theorem OMA.solution : OMA.R_oeis_a240130_R1_H2_R1.H3 := by
  intro p h1 h2 x0
  by_cases c3501 : p ≤ 4000
  · exact C3501 p (by omega) c3501 x0
  by_cases c4001 : p ≤ 4500
  · exact C4001 p (by omega) c4001 x0
  exact C4501 p (by omega) h2 x0
