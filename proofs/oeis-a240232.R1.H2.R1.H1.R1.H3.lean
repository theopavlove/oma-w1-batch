import OMAReductions.R_oeis_a240232_R1_H2_R1_H1_R1

namespace OMA.Sol_oeis_a240232_R1_H2_R1_H1_R1_H3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C6001 : ∀ p : ℕ, 6001 ≤ p → p ≤ 6500 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
  interval_cases p
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨36, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨88, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨84, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨126, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨36, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨54, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨48, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨132, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨72, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨52, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨126, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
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
theorem C6501 : ∀ p : ℕ, 6501 ≤ p → p ≤ 7000 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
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
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨180, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨90, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨120, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨52, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨28, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨166, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨34, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨40, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨78, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨48, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C7001 : ∀ p : ℕ, 7001 ≤ p → p ≤ 7500 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
  interval_cases p
  · exact ⟨120, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨40, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨336, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨48, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨78, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨54, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨108, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C7501 : ∀ p : ℕ, 7501 ≤ p → p ≤ 8000 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
  interval_cases p
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨138, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨286, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨136, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨28, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨48, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨36, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨34, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨132, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem C8001 : ∀ p : ℕ, 8001 ≤ p → p ≤ 8500 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
  interval_cases p
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨102, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨102, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨150, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨84, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨40, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨148, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨40, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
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
theorem C8501 : ∀ p : ℕ, 8501 ≤ p → p ≤ 9000 → Nat.Prime p → p % 4 = 1 → 
    ∃ a : ℕ, 0 < a ∧ Nat.Prime (p + a) ∧ Nat.Prime (p + a ^ 2) := by
  intro p h1 h2 x0 x1
  interval_cases p
  · exact ⟨360, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨30, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨120, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨54, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨16, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨12, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨78, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨6, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨78, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨60, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨138, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨28, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨4, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨96, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨66, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨76, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · exact ⟨46, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨24, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨276, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨48, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨22, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨18, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨10, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact ⟨42, by norm_num, by norm_num, by norm_num⟩
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · norm_num at x0
  · exact absurd x1 (by decide)
  · norm_num at x0

end OMA.Sol_oeis_a240232_R1_H2_R1_H1_R1_H3

open OMA.Sol_oeis_a240232_R1_H2_R1_H1_R1_H3 in
theorem OMA.solution : OMA.R_oeis_a240232_R1_H2_R1_H1_R1.H3 := by
  intro p h1 h2 x0 x1
  by_cases c6001 : p ≤ 6500
  · exact C6001 p (by omega) c6001 x0 x1
  by_cases c6501 : p ≤ 7000
  · exact C6501 p (by omega) c6501 x0 x1
  by_cases c7001 : p ≤ 7500
  · exact C7001 p (by omega) c7001 x0 x1
  by_cases c7501 : p ≤ 8000
  · exact C7501 p (by omega) c7501 x0 x1
  by_cases c8001 : p ≤ 8500
  · exact C8001 p (by omega) c8001 x0 x1
  exact C8501 p (by omega) h2 x0 x1
