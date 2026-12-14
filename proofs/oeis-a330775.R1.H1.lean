import OMAReductions.R_oeis_a330775_R1
-- Step oeis-a330775.R1.H1: hypothesis H1 of reduction oeis-a330775.R1
-- Credit: @muhuuh

/-!
A finite check: every prime `p ≤ 400` has an explicit even `0 < m ≤ p` with `m * p + 1` prime,
and the other values are not prime.  `isP` is a trial-division test that only looks at
divisors below `120`, so each primality check below is a cheap kernel computation.
-/

/-- primality test: `n < 14400` and no divisor `2 ≤ d < 120` with `d < n`. -/
def isP (n : ℕ) : Bool :=
  n < 14400 && 2 ≤ n && (List.range 120).all (fun d => d < 2 || (n ≤ d || n % d != 0))

lemma isP_spec {n : ℕ} (h : isP n = true) : Nat.Prime n := by
  simp only [isP, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    decide_eq_true_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨hn, h2⟩, hd⟩ := h
  rw [Nat.prime_def_le_sqrt]
  refine ⟨h2, fun m hm2 hms hmd => ?_⟩
  have hsq : m * m ≤ n := Nat.le_sqrt.mp hms
  have hm120 : m < 120 := by
    rw [← Nat.mul_self_lt_mul_self_iff]
    calc m * m ≤ n := hsq
      _ < 14400 := hn
      _ = 120 * 120 := by norm_num
  rcases hd m hm120 with hlt | hrest
  · omega
  rcases hrest with hle | hmod
  · have h1 : m * m ≤ m := le_trans hsq hle
    nlinarith
  · exact hmod (Nat.dvd_iff_mod_eq_zero.mp hmd)

set_option maxHeartbeats 1200000 in
theorem OMA.solution : OMA.R_oeis_a330775_R1.H1 := by
  intro p hp hprime
  interval_cases p <;> first
    | exact absurd hprime.two_le (by omega)
    | exact ⟨2, ⟨1, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨4, ⟨2, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨6, ⟨3, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨8, ⟨4, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨10, ⟨5, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨12, ⟨6, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨14, ⟨7, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨18, ⟨9, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨24, ⟨12, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exact ⟨26, ⟨13, rfl⟩, by norm_num, by norm_num, isP_spec (by rfl)⟩
    | exfalso
      norm_num at hprime
