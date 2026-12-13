import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R1_H2_R1_H1_R2_H2_R1_H2_R1_H2_R2
import Mathlib.NumberTheory.LucasPrimality

abbrev g : ZMod 269665073 := 3

/-! Proof of the case where 131 divides the 2-adic valuation. -/

theorem lucas269_half : g ^ 134832536 = 269665072 := by
  have s0 : g ^ 1 = 3 := pow_one _
  have s1 : g ^ 2 = 9 := by
    have e : g ^ 2 = (g ^ 1) ^ 2 := by rw [← pow_mul]
    rw [e, s0]; decide +kernel
  have s2 : g ^ 4 = 81 := by
    have e : g ^ 4 = (g ^ 2) ^ 2 := by rw [← pow_mul]
    rw [e, s1]; decide +kernel
  have s3 : g ^ 8 = 6561 := by
    have e : g ^ 8 = (g ^ 4) ^ 2 := by rw [← pow_mul]
    rw [e, s2]; decide +kernel
  have s4 : g ^ 16 = 43046721 := by
    have e : g ^ 16 = (g ^ 8) ^ 2 := by rw [← pow_mul]
    rw [e, s3]; decide +kernel
  have s5 : g ^ 32 = 190162888 := by
    have e : g ^ 32 = (g ^ 16) ^ 2 := by rw [← pow_mul]
    rw [e, s4]; decide +kernel
  have s6 : g ^ 64 = 21574490 := by
    have e : g ^ 64 = (g ^ 32) ^ 2 := by rw [← pow_mul]
    rw [e, s5]; decide +kernel
  have s7 : g ^ 128 = 253192647 := by
    have e : g ^ 128 = (g ^ 64) ^ 2 := by rw [← pow_mul]
    rw [e, s6]; decide +kernel
  have s8 : g ^ 257 = 139685562 := by
    have e : g ^ 257 = (g ^ 128) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s7]; decide +kernel
  have s9 : g ^ 514 = 50606781 := by
    have e : g ^ 514 = (g ^ 257) ^ 2 := by rw [← pow_mul]
    rw [e, s8]; decide +kernel
  have s10 : g ^ 1028 = 140785960 := by
    have e : g ^ 1028 = (g ^ 514) ^ 2 := by rw [← pow_mul]
    rw [e, s9]; decide +kernel
  have s11 : g ^ 2057 = 74248206 := by
    have e : g ^ 2057 = (g ^ 1028) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s10]; decide +kernel
  have s12 : g ^ 4114 = 107740530 := by
    have e : g ^ 4114 = (g ^ 2057) ^ 2 := by rw [← pow_mul]
    rw [e, s11]; decide +kernel
  have s13 : g ^ 8229 = 47973224 := by
    have e : g ^ 8229 = (g ^ 4114) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s12]; decide +kernel
  have s14 : g ^ 16459 = 247838490 := by
    have e : g ^ 16459 = (g ^ 8229) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s13]; decide +kernel
  have s15 : g ^ 32918 = 238881607 := by
    have e : g ^ 32918 = (g ^ 16459) ^ 2 := by rw [← pow_mul]
    rw [e, s14]; decide +kernel
  have s16 : g ^ 65836 = 105561119 := by
    have e : g ^ 65836 = (g ^ 32918) ^ 2 := by rw [← pow_mul]
    rw [e, s15]; decide +kernel
  have s17 : g ^ 131672 = 79652729 := by
    have e : g ^ 131672 = (g ^ 65836) ^ 2 := by rw [← pow_mul]
    rw [e, s16]; decide +kernel
  have s18 : g ^ 263344 = 97211656 := by
    have e : g ^ 263344 = (g ^ 131672) ^ 2 := by rw [← pow_mul]
    rw [e, s17]; decide +kernel
  have s19 : g ^ 526689 = 25165865 := by
    have e : g ^ 526689 = (g ^ 263344) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s18]; decide +kernel
  have s20 : g ^ 1053379 = 67658174 := by
    have e : g ^ 1053379 = (g ^ 526689) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s19]; decide +kernel
  have s21 : g ^ 2106758 = 253882048 := by
    have e : g ^ 2106758 = (g ^ 1053379) ^ 2 := by rw [← pow_mul]
    rw [e, s20]; decide +kernel
  have s22 : g ^ 4213516 = 227636729 := by
    have e : g ^ 4213516 = (g ^ 2106758) ^ 2 := by rw [← pow_mul]
    rw [e, s21]; decide +kernel
  have s23 : g ^ 8427033 = 164700761 := by
    have e : g ^ 8427033 = (g ^ 4213516) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s22]; decide +kernel
  have s24 : g ^ 16854067 = 26353727 := by
    have e : g ^ 16854067 = (g ^ 8427033) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s23]; decide +kernel
  have s25 : g ^ 33708134 = 36924978 := by
    have e : g ^ 33708134 = (g ^ 16854067) ^ 2 := by rw [← pow_mul]
    rw [e, s24]; decide +kernel
  have s26 : g ^ 67416268 = 155040111 := by
    have e : g ^ 67416268 = (g ^ 33708134) ^ 2 := by rw [← pow_mul]
    rw [e, s25]; decide +kernel
  have s27 : g ^ 134832536 = 269665072 := by
    have e : g ^ 134832536 = (g ^ 67416268) ^ 2 := by rw [← pow_mul]
    rw [e, s26]; decide +kernel
  exact s27

theorem lucas269_a : g ^ 2058512 = 208315157 := by
  have s0 : g ^ 1 = 3 := pow_one _
  have s1 : g ^ 3 = 27 := by
    have e : g ^ 3 = (g ^ 1) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s0]; decide +kernel
  have s2 : g ^ 7 = 2187 := by
    have e : g ^ 7 = (g ^ 3) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s1]; decide +kernel
  have s3 : g ^ 15 = 14348907 := by
    have e : g ^ 15 = (g ^ 7) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s2]; decide +kernel
  have s4 : g ^ 31 = 153275987 := by
    have e : g ^ 31 = (g ^ 15) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s3]; decide +kernel
  have s5 : g ^ 62 = 152211095 := by
    have e : g ^ 62 = (g ^ 31) ^ 2 := by rw [← pow_mul]
    rw [e, s4]; decide +kernel
  have s6 : g ^ 125 = 129228649 := by
    have e : g ^ 125 = (g ^ 62) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s5]; decide +kernel
  have s7 : g ^ 251 = 3520811 := by
    have e : g ^ 251 = (g ^ 125) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s6]; decide +kernel
  have s8 : g ^ 502 = 146022057 := by
    have e : g ^ 502 = (g ^ 251) ^ 2 := by rw [← pow_mul]
    rw [e, s7]; decide +kernel
  have s9 : g ^ 1005 = 233624475 := by
    have e : g ^ 1005 = (g ^ 502) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s8]; decide +kernel
  have s10 : g ^ 2010 = 92915693 := by
    have e : g ^ 2010 = (g ^ 1005) ^ 2 := by rw [← pow_mul]
    rw [e, s9]; decide +kernel
  have s11 : g ^ 4020 = 41900614 := by
    have e : g ^ 4020 = (g ^ 2010) ^ 2 := by rw [← pow_mul]
    rw [e, s10]; decide +kernel
  have s12 : g ^ 8041 = 223220867 := by
    have e : g ^ 8041 = (g ^ 4020) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s11]; decide +kernel
  have s13 : g ^ 16082 = 138454859 := by
    have e : g ^ 16082 = (g ^ 8041) ^ 2 := by rw [← pow_mul]
    rw [e, s12]; decide +kernel
  have s14 : g ^ 32164 = 59420777 := by
    have e : g ^ 32164 = (g ^ 16082) ^ 2 := by rw [← pow_mul]
    rw [e, s13]; decide +kernel
  have s15 : g ^ 64328 = 117441624 := by
    have e : g ^ 64328 = (g ^ 32164) ^ 2 := by rw [← pow_mul]
    rw [e, s14]; decide +kernel
  have s16 : g ^ 128657 = 25978984 := by
    have e : g ^ 128657 = (g ^ 64328) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s15]; decide +kernel
  have s17 : g ^ 257314 = 112240630 := by
    have e : g ^ 257314 = (g ^ 128657) ^ 2 := by rw [← pow_mul]
    rw [e, s16]; decide +kernel
  have s18 : g ^ 514628 = 166881666 := by
    have e : g ^ 514628 = (g ^ 257314) ^ 2 := by rw [← pow_mul]
    rw [e, s17]; decide +kernel
  have s19 : g ^ 1029256 = 191521619 := by
    have e : g ^ 1029256 = (g ^ 514628) ^ 2 := by rw [← pow_mul]
    rw [e, s18]; decide +kernel
  have s20 : g ^ 2058512 = 208315157 := by
    have e : g ^ 2058512 = (g ^ 1029256) ^ 2 := by rw [← pow_mul]
    rw [e, s19]; decide +kernel
  exact s20

theorem lucas269_b : g ^ 2096 = 221449475 := by
  have s0 : g ^ 1 = 3 := pow_one _
  have s1 : g ^ 2 = 9 := by
    have e : g ^ 2 = (g ^ 1) ^ 2 := by rw [← pow_mul]
    rw [e, s0]; decide +kernel
  have s2 : g ^ 4 = 81 := by
    have e : g ^ 4 = (g ^ 2) ^ 2 := by rw [← pow_mul]
    rw [e, s1]; decide +kernel
  have s3 : g ^ 8 = 6561 := by
    have e : g ^ 8 = (g ^ 4) ^ 2 := by rw [← pow_mul]
    rw [e, s2]; decide +kernel
  have s4 : g ^ 16 = 43046721 := by
    have e : g ^ 16 = (g ^ 8) ^ 2 := by rw [← pow_mul]
    rw [e, s3]; decide +kernel
  have s5 : g ^ 32 = 190162888 := by
    have e : g ^ 32 = (g ^ 16) ^ 2 := by rw [← pow_mul]
    rw [e, s4]; decide +kernel
  have s6 : g ^ 65 = 64723470 := by
    have e : g ^ 65 = (g ^ 32) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s5]; decide +kernel
  have s7 : g ^ 131 = 94574644 := by
    have e : g ^ 131 = (g ^ 65) ^ 2 * g ^ 1 := by
      rw [← pow_mul, ← pow_add]
    rw [e, s6]; decide +kernel
  have s8 : g ^ 262 = 235457441 := by
    have e : g ^ 262 = (g ^ 131) ^ 2 := by rw [← pow_mul]
    rw [e, s7]; decide +kernel
  have s9 : g ^ 524 = 121137356 := by
    have e : g ^ 524 = (g ^ 262) ^ 2 := by rw [← pow_mul]
    rw [e, s8]; decide +kernel
  have s10 : g ^ 1048 = 180273279 := by
    have e : g ^ 1048 = (g ^ 524) ^ 2 := by rw [← pow_mul]
    rw [e, s9]; decide +kernel
  have s11 : g ^ 2096 = 221449475 := by
    have e : g ^ 2096 = (g ^ 1048) ^ 2 := by rw [← pow_mul]
    rw [e, s10]; decide +kernel
  exact s11

theorem prime269665073 : Nat.Prime 269665073 := by
  apply lucas_primality 269665073 3
  · have e : g ^ (269665073 - 1)
        = (g ^ 134832536) ^ 2 := by rw [← pow_mul]
    rw [e, lucas269_half]; decide +kernel
  · intro q hq hdvd
    have hfact : q ∣ 16 * 131 * 128657 := hdvd
    rcases (hq.dvd_mul.mp hfact) with h | h
    · rcases (hq.dvd_mul.mp h) with h16 | h131
      · have h2 : q ∣ 2 := hq.dvd_of_dvd_pow (show q ∣ 2 ^ 4 from h16)
        have hqeq : q = 2 := (Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp h2
        rw [hqeq]
        show g ^ 134832536 ≠ 1
        rw [lucas269_half]; decide +kernel
      · have hqeq : q = 131 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp h131
        rw [hqeq]
        show g ^ 2058512 ≠ 1
        rw [lucas269_a]; decide +kernel
    · have hqeq : q = 128657 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp h
      rw [hqeq]
      show g ^ 2096 ≠ 1
      rw [lucas269_b]; decide +kernel

theorem dvd269665073 : (269665073 : ℕ) ∣ 2 ^ 262 + 1 := by decide +kernel

theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R1_H2_R1_H1_R2_H2_R1_H2_R1_H2_R2.H1 := by
  refine ⟨0, ?_⟩
  intro n hn hu _ _ _ _ _ _ hbud _ ha4 _ _ h131 _
  obtain ⟨t, ht⟩ := h131
  have ht2 : t % 2 = 0 := by omega
  obtain ⟨w, hw⟩ : ∃ w, t = 2 * w := ⟨t / 2, by omega⟩
  have hwodd : w % 2 = 1 := by omega
  have ha262 : padicValNat 2 n = 262 * w := by rw [ht, hw]; ring
  have hdvd262 : 2 ^ 262 + 1 ∣ 2 ^ padicValNat 2 n + 1 := by
    have h := Odd.nat_add_dvd_pow_add_pow (2 ^ 262) 1 (n := w) (Nat.odd_iff.mpr hwodd)
    rw [one_pow, ← pow_mul, ← ha262] at h
    exact h
  have hpdvd : (269665073 : ℕ) ∣ 2 ^ padicValNat 2 n + 1 := dvd269665073.trans hdvd262
  obtain ⟨P, hseed, -, h3, -, -, -⟩ :=
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R1_H2_R1_H1_R2_H2_R1_H2_R1_H2_R2.closed_of hn hu hbud ha4 (dvd_refl _)
  have hmem : (269665073 : ℕ) ∈ P := hseed 269665073 prime269665073 (by norm_num) (by norm_num) hpdvd
  have h5 : (269665073 : ℕ) = 5 := h3 269665073 hmem (by norm_num)
  norm_num at h5
