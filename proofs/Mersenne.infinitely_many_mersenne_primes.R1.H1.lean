import OMAReductions.R_Mersenne_infinitely_many_mersenne_primes_R1

-- Credit: @Oceanswave

private lemma iter_eq_lucasLehmer_s (k : ℕ) :
    (fun x : ℤ => x ^ 2 - 2)^[k] 4 = LucasLehmer.s k := by
  induction k <;> simp [*, Function.iterate_succ_apply', LucasLehmer.s]

theorem OMA.solution : OMA.R_Mersenne_infinitely_many_mersenne_primes_R1.H1 := by
  intro h2
  apply Set.infinite_of_forall_exists_gt
  intro N
  obtain ⟨p, hp, hdvd⟩ := h2 (N + 1)
  obtain ⟨p', rfl⟩ : ∃ p' : ℕ, p = p' + 2 := ⟨p - 2, by omega⟩
  refine ⟨p' + 2, lucas_lehmer_sufficiency _ (by omega) ?_, by omega⟩
  show LucasLehmer.sZMod (p' + 2) (p' + 2 - 2) = 0
  rw [LucasLehmer.sZMod_eq_s, ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hc : ((2 ^ (p' + 2) - 1 : ℕ) : ℤ) = (2 : ℤ) ^ (p' + 2) - 1 := by
    rw [Nat.cast_sub (Nat.one_le_pow _ _ (by decide))]
    push_cast
    ring
  rw [hc, ← iter_eq_lucasLehmer_s]
  exact hdvd
