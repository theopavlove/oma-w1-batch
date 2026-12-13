import OMAReductions.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R1_H1_R1_H1_R2_H1_R1_H2_R1_H2_R2_H1_R1_H1_R1_H2_R1_H1_R1_H2_R1

-- Step Erdos1052.erdos_1052.R2.H2.R3.H1.R1.H1.R1.H1.R2.H1.R1.H2.R1.H2.R2.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2:
-- hypothesis H2 of reduction Erdos1052.erdos_1052.R2.H2.R3.H1.R1.H1.R1.H1.R2.H1.R1.H2.R1.H2.R2.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1
-- Credit: @theopavlove
--
-- The filtered set is empty, so M = K = 0 works. A filter element carries the two
-- Mersenne exponents j (j % 4 = 1) and l (l % 8 = 5) with 2*j < l and
-- Y = 2^l - 2^(l-j) - 1, hence m = 2^j * Y = 2^(j+l) - 2^l - 2^j. In ZMod 17 the
-- order of 2 is 8, so the residue of m only depends on j % 8, and j % 8 is 1 or 5:
--   j % 8 = 1: m = 64 - 32 - 2 = 13, so 17 divides 64*m+1 = 2^6*m+1;
--   j % 8 = 5: m = 4 - 32 - 32 = 8, so 17 divides 2*m+1 = 2^1*m+1.
-- Both 2^6*m+1 and 2^1*m+1 lie in S by the chain condition (indices 5 and 0), and
-- every element of S is a prime larger than 29, so neither can be a multiple of 17.

/-!
# The two-Mersenne fork, j % 4 = 1 and l % 8 = 5

See the header comment: the filter is empty because 17 divides 64*m+1 or 2*m+1 while
both are primes of S larger than 17.
-/

theorem OMA.pw17 (n : ℕ) : (2 : ZMod 17) ^ n = 2 ^ (n % 8) := by
  have h256 : (2 : ZMod 17) ^ 8 = 1 := by decide
  conv_lhs => rw [← Nat.div_add_mod n 8, pow_add, pow_mul, h256, one_pow, one_mul]

theorem OMA.mod17_dvd (m j l : ℕ) (hj : j % 4 = 1) (hl : l % 8 = 5) (hjl : j < l) (Y : ℤ)
    (hY : Y = (2:ℤ)^l - (2:ℤ)^(l-j) - 1) (hm : (m:ℤ) = (2:ℤ)^j * Y) :
    (17:ℤ) ∣ 64 * (m:ℤ) + 1 ∨ (17:ℤ) ∣ 2 * (m:ℤ) + 1 := by
  have hprod : (2:ℤ)^j * Y = (2:ℤ)^(j+l) - (2:ℤ)^l - (2:ℤ)^j := by
    rw [hY, mul_sub, mul_sub, mul_one, ← pow_add, ← pow_add]
    rw [Nat.add_sub_cancel' (le_of_lt hjl)]
  rcases (show j % 8 = 1 ∨ j % 8 = 5 from by omega) with h8 | h8
  · left
    have h6 : (j + l) % 8 = 6 := by omega
    have hz : (((64 * (m:ℤ) + 1 : ℤ)) : ZMod 17) = 0 := by
      rw [hm, hprod]
      push_cast
      rw [OMA.pw17 (j + l), OMA.pw17 l, OMA.pw17 j, h6, hl, h8]
      decide
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 17).mp hz
  · right
    have h6 : (j + l) % 8 = 2 := by omega
    have hz : (((2 * (m:ℤ) + 1 : ℤ)) : ZMod 17) = 0 := by
      rw [hm, hprod]
      push_cast
      rw [OMA.pw17 (j + l), OMA.pw17 l, OMA.pw17 j, h6, hl, h8]
      decide
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 17).mp hz

theorem OMA.solution :
    OMA.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R1_H1_R1_H1_R2_H1_R1_H2_R1_H2_R2_H1_R1_H1_R1_H2_R1_H1_R1_H2_R1.H2 := by
  classical
  intro c hc hc2
  refine ⟨0, 0, ?_⟩
  intro a S
  dsimp only
  intro h5a h28 h4S hsub hprim heq
  by_contra hne
  rw [not_le] at hne
  obtain ⟨q, hq⟩ := Finset.card_pos.mp hne
  rw [Finset.mem_filter] at hq
  obtain ⟨hqS, hqP⟩ := hq
  obtain ⟨-, m, -, -, hmMax, hchain, -, -, -, -, -, -, hex⟩ := hqP
  obtain ⟨p, hp, j, -, -, -, Y, -, hmY, -, -, l, -, hjl, -, hYl, hj4, hl8⟩ := hex
  have hm30 : 30 ≤ m := by
    have h1 : 29 < m := lt_of_le_of_lt (le_max_left 29 (max c 0)) hmMax
    omega
  have hd : 17 ∣ 64 * m + 1 ∨ 17 ∣ 2 * m + 1 := by
    rcases OMA.mod17_dvd m j l hj4 hl8 hjl Y hYl hmY with h | h
    · left
      exact_mod_cast h
    · right
      exact_mod_cast h
  rcases hd with hd | hd
  · have hmem : 64 * m + 1 ∈ S := by simpa using hchain 5 (by norm_num)
    have hp64 : (64 * m + 1).Prime := (hprim _ hmem).1
    have h17 : 64 * m + 1 = 17 := (hp64.dvd_iff_eq (by norm_num)).mp hd
    omega
  · have hmem : 2 * m + 1 ∈ S := by simpa using hchain 0 (by norm_num)
    have hp2 : (2 * m + 1).Prime := (hprim _ hmem).1
    have h17 : 2 * m + 1 = 17 := (hp2.dvd_iff_eq (by norm_num)).mp hd
    omega
