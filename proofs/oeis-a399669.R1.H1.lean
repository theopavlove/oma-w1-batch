import OMAReductions.R_oeis_a399669_R1

namespace OMA.A399669Certificate

private abbrev Claim (n : ℕ) : Prop :=
  ∃ p : ℕ, p.Prime ∧ p < 2 * n ∧ ¬ (2 * n - p).Prime ∧ (2 * n + 2 - p).Prime

set_option maxRecDepth 200000 in
set_option maxHeartbeats 4000000 in
theorem solve : OMA.R_oeis_a399669_R1.H1 := by
  intro n hn hlo
  have h106 : 106 ≤ n := by omega
  interval_cases n <;>
    first
    | exact ⟨3, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨5, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨7, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨79, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨61, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨67, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨31, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨29, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨47, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨19, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨11, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨37, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨43, by norm_num, by omega, by decide +kernel, by decide +kernel⟩
    | exact ⟨109, by norm_num, by omega, by decide +kernel, by decide +kernel⟩

end OMA.A399669Certificate

theorem OMA.solution : OMA.R_oeis_a399669_R1.H1 :=
  OMA.A399669Certificate.solve
