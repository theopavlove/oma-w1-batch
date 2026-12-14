import OMAReductions.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1_H2_R1

-- Problem: step H1 of Erdos542.erdos_542.variants.one_add_little_o.R1.H2.R1.H2.R1
-- Credit: @theopavlove

/-!
# The case `8 ∈ A` of Erdős's problem 542

If `A ⊆ {1, …, n}` is lcm-free (`lcm a b > n` for distinct `a, b ∈ A`) and `8 ∈ A`, then
`∑_{a ∈ A} 1 / a ≤ 1 + o(1)`.

The shape of the argument is the one that proves the case `6 ∈ A` in the parent reduction, with the
thresholds that `8 ∈ A` forces. Every other member satisfies `n < lcm 8 a ≤ 8 a`, hence `a > n / 8`;
if `a` is even then `lcm 8 a ∣ 4 a`, so `a > n / 4`, and that is what rules out the even members of
the band `n / 7 < a ≤ n / 6`. Each `a` is charged to a weighted set of its multiples, the charges of
two members are disjoint (`lcm a b > n`), and the total charge lives on the integers that are not
multiples of `8`, whose harmonic weight is `7 / 8` of the whole tail.
-/

namespace OMA

open Finset

/-- Weight of the integer `m`: `1 / m` above `n / 2`, `1 / (2 m)` above `n / 3`, `1 / (6 m)` above
`n / 5`, `2 / (15 m)` for odd `m` above `n / 7`, and `0` below. -/
noncomputable def w8 (n m : ℕ) : ℝ :=
  if n < 2 * m then (1 : ℝ) / (m : ℝ)
  else if n < 3 * m then (1 : ℝ) / (2 * (m : ℝ))
  else if n < 5 * m then (1 : ℝ) / (6 * (m : ℝ))
  else if n < 6 * m then 0
  else if n < 7 * m then (if Odd m then (2 : ℝ) / (15 * (m : ℝ)) else 0)
  else 0

lemma w8_nonneg (n m : ℕ) : 0 ≤ w8 n m := by
  rcases Nat.eq_zero_or_pos m with h0 | hm
  · subst h0
    simp [w8]
  · have hmR : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
    unfold w8
    split_ifs <;> positivity

lemma w8_top {n m : ℕ} (h : n < 2 * m) : w8 n m = (1 : ℝ) / (m : ℝ) := by
  unfold w8
  rw [if_pos h]

lemma w8_mid {n m : ℕ} (h1 : ¬ n < 2 * m) (h2 : n < 3 * m) :
    w8 n m = (1 : ℝ) / (2 * (m : ℝ)) := by
  unfold w8
  rw [if_neg h1, if_pos h2]

lemma w8_low {n m : ℕ} (h1 : ¬ n < 2 * m) (h2 : ¬ n < 3 * m) (h3 : n < 5 * m) :
    w8 n m = (1 : ℝ) / (6 * (m : ℝ)) := by
  unfold w8
  rw [if_neg h1, if_neg h2, if_pos h3]

lemma w8_odd {n m : ℕ} (h1 : ¬ n < 2 * m) (h2 : ¬ n < 3 * m) (h3 : ¬ n < 5 * m)
    (h4 : ¬ n < 6 * m) (h5 : n < 7 * m) (ho : Odd m) :
    w8 n m = (2 : ℝ) / (15 * (m : ℝ)) := by
  unfold w8
  rw [if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_pos h5, if_pos ho]

lemma w8_zero {n m : ℕ} (h1 : ¬ n < 2 * m) (h2 : ¬ n < 3 * m) (h3 : ¬ n < 5 * m)
    (h4 : Odd m → n < 7 * m → n < 6 * m) : w8 n m = 0 := by
  unfold w8
  rw [if_neg h1, if_neg h2, if_neg h3]
  by_cases h5 : n < 6 * m
  · rw [if_pos h5]
  · rw [if_neg h5]
    by_cases h6 : n < 7 * m
    · rw [if_pos h6]
      rw [if_neg]
      intro ho
      exact absurd (h4 ho h6) h5
    · rw [if_neg h6]

/-- A harmonic tail that skips the multiples of `8` carries the density `7 / 8`. -/
lemma not_dvd_eight_tail (a b : ℕ) (ha : 8 ≤ a) (hab : a ≤ b) :
    ∑ m ∈ (Ioc a b).filter (fun m => m % 8 ≠ 0), (1 : ℝ) / m ≤
      (7 / 8) * (Real.log b - Real.log a) + 1 / a := by
  have hsplit :
      ∑ m ∈ (Ioc a b).filter (fun m => m % 8 ≠ 0), (1 : ℝ) / m +
        ∑ m ∈ (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)), (1 : ℝ) / m =
      ∑ m ∈ Ioc a b, (1 : ℝ) / m :=
    Finset.sum_filter_add_sum_filter_not (Ioc a b) (fun m => m % 8 ≠ 0) (fun m => (1 : ℝ) / m)
  have htot :=
    OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1.tail_le_log a (by omega) b hab
  have hfilt : (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)) =
      (Ioc (a / 8) (b / 8)).image (fun k => 8 * k) := by
    ext m
    simp only [mem_filter, mem_Ioc, mem_image, not_not]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨m / 8, ⟨?_, ?_⟩, ?_⟩ <;> omega
    · rintro ⟨k, ⟨h1, h2⟩, rfl⟩
      refine ⟨⟨?_, ?_⟩, ?_⟩ <;> omega
  have hsum8 : ∑ m ∈ (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)), (1 : ℝ) / m =
      (1 / 8 : ℝ) * ∑ k ∈ Ioc (a / 8) (b / 8), (1 : ℝ) / k := by
    rw [hfilt, Finset.sum_image]
    · rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k _
      push_cast
      ring
    · intro k _ k' _ h
      dsimp only at h
      omega
  have hlow := OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1_H2_R1.log_le_tail
    (a / 8) (b / 8) (by omega) (Nat.div_le_div_right hab)
  have hapos : (0 : ℝ) < a := by exact_mod_cast (by omega : 0 < a)
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have ha8 : ((a / 8 : ℕ) : ℝ) + 1 ≤ ((a : ℝ) + 8) / 8 := by
    have h1 : 8 * (a / 8) ≤ a := Nat.mul_div_le a 8
    have h1R : (8 : ℝ) * (a / 8 : ℕ) ≤ a := by exact_mod_cast h1
    linarith
  have hb8 : (b : ℝ) / 8 ≤ ((b / 8 : ℕ) : ℝ) + 1 := by
    have h1 : b < 8 * (b / 8 + 1) := Nat.lt_mul_div_succ b (by omega)
    have h1R : (b : ℝ) < 8 * ((b / 8 : ℕ) + 1) := by exact_mod_cast h1
    linarith
  have hlogb : Real.log ((b : ℝ) / 8) ≤ Real.log (((b / 8 : ℕ) : ℝ) + 1) :=
    Real.log_le_log (by positivity) hb8
  have hloga : Real.log (((a / 8 : ℕ) : ℝ) + 1) ≤ Real.log (((a : ℝ) + 8) / 8) :=
    Real.log_le_log (by positivity) ha8
  rw [Real.log_div hbpos.ne' (by norm_num)] at hlogb
  rw [Real.log_div (by linarith) (by norm_num)] at hloga
  have hlog_err : Real.log ((a : ℝ) + 8) - Real.log a ≤ 8 / a := by
    have h := Real.log_le_sub_one_of_pos (show (0 : ℝ) < ((a : ℝ) + 8) / a by positivity)
    rw [Real.log_div (by linarith) hapos.ne'] at h
    have e : ((a : ℝ) + 8) / a - 1 = 8 / a := by field_simp; ring
    linarith
  have hsum8_low : (1 / 8 : ℝ) *
      (Real.log (((b / 8 : ℕ) : ℝ) + 1) - Real.log (((a / 8 : ℕ) : ℝ) + 1)) ≤
      ∑ m ∈ (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)), (1 : ℝ) / m := by
    rw [hsum8]
    linarith
  have h8_ge : (1 / 8 : ℝ) * (Real.log b - Real.log a) - 1 / a ≤
      ∑ m ∈ (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)), (1 : ℝ) / m := by
    have h1 : Real.log b - Real.log a - 8 / a ≤
        Real.log (((b / 8 : ℕ) : ℝ) + 1) - Real.log (((a / 8 : ℕ) : ℝ) + 1) := by linarith
    calc (1 / 8 : ℝ) * (Real.log b - Real.log a) - 1 / a
        = (1 / 8 : ℝ) * (Real.log b - Real.log a - 8 / a) := by ring
      _ ≤ (1 / 8 : ℝ) *
            (Real.log (((b / 8 : ℕ) : ℝ) + 1) - Real.log (((a / 8 : ℕ) : ℝ) + 1)) := by linarith
      _ ≤ ∑ m ∈ (Ioc a b).filter (fun m => ¬ (m % 8 ≠ 0)), (1 : ℝ) / m := hsum8_low
  linarith

/-- `log a - log b ≤ log c + 1 / b` as soon as `a < c (b + 1)`. -/
lemma log_sub_log_bound {a b : ℕ} {c : ℝ} (hb : 1 ≤ b) (ha : b ≤ a) (hc : 1 < c)
    (h : (a : ℝ) < c * ((b : ℝ) + 1)) :
    Real.log a - Real.log b ≤ Real.log c + 1 / (b : ℝ) := by
  have hbR : (0 : ℝ) < (b : ℝ) := by exact_mod_cast hb
  have hba : (b : ℝ) ≤ (a : ℝ) := by exact_mod_cast ha
  have haR : (0 : ℝ) < (a : ℝ) := by linarith
  have hcR : (0 : ℝ) < c := by linarith
  have h1 : (a : ℝ) / (b : ℝ) < c * ((b : ℝ) + 1) / (b : ℝ) :=
    div_lt_div_of_pos_right h hbR
  have h2 : c * ((b : ℝ) + 1) / (b : ℝ) = c * (1 + 1 / (b : ℝ)) := by
    have hbne : (b : ℝ) ≠ 0 := hbR.ne'
    field_simp [hbne]
  have h3 : Real.log ((a : ℝ) / (b : ℝ)) ≤ Real.log (c * (1 + 1 / (b : ℝ))) := by
    refine Real.log_le_log (by positivity) ?_
    rw [← h2]
    exact le_of_lt h1
  rw [Real.log_div haR.ne' hbR.ne', Real.log_mul hcR.ne' (by positivity)] at h3
  have h4 : Real.log (1 + 1 / (b : ℝ)) ≤ 1 / (b : ℝ) := by
    have h5 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 1 + 1 / (b : ℝ) by positivity)
    linarith
  linarith

/-- `log (7 / 6) < 155 / 1000`. -/
lemma log_seven_sixths_lt : Real.log (7 / 6 : ℝ) < 155 / 1000 := by
  rw [Real.log_lt_iff_lt_exp (by norm_num)]
  have h := Real.sum_le_exp_of_nonneg (show (0 : ℝ) ≤ 155 / 1000 by norm_num) 4
  norm_num [Finset.sum_range_succ, Nat.factorial] at h
  linarith

/-- The charge of one member: its reciprocal is covered by the weights of its own multiples. -/
lemma cover_step (n a : ℕ) (ha1 : 1 ≤ a) (han : a ≤ n) (ha8 : n < 8 * a) (M : Finset ℕ)
    (hM : ∀ j : ℕ, 1 ≤ j → j ≤ 7 → j * a ≤ n → j * a ∈ M)
    (hpar : ¬ n < 6 * a → n < 7 * a → Odd a) :
    (1 : ℝ) / (a : ℝ) ≤ ∑ m ∈ M, w8 n m := by
  have haR : (0 : ℝ) < (a : ℝ) := by exact_mod_cast ha1
  by_cases h2 : n < 2 * a
  · have hmem : a ∈ M := by simpa using hM 1 le_rfl (by norm_num) (by omega)
    calc (1 : ℝ) / (a : ℝ) = w8 n a := (w8_top h2).symm
      _ ≤ ∑ m ∈ M, w8 n m := Finset.single_le_sum (fun m _ => w8_nonneg n m) hmem
  · by_cases h3 : n < 3 * a
    · have hsub : ({a, 2 * a} : Finset ℕ) ⊆ M := by
        intro x hx
        simp only [mem_insert, mem_singleton] at hx
        rcases hx with rfl | rfl
        · simpa using hM 1 le_rfl (by norm_num) (by omega)
        · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
      have hsum : ∑ m ∈ ({a, 2 * a} : Finset ℕ), w8 n m = w8 n a + w8 n (2 * a) := by
        rw [Finset.sum_pair (by omega)]
      have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
      rw [hsum, w8_mid (m := a) h2 h3, w8_top (m := 2 * a) (by omega)] at hle
      push_cast at hle
      have hid : (1 : ℝ) / (a : ℝ) = 1 / (2 * (a : ℝ)) + 1 / (2 * (a : ℝ)) := by
        field_simp
        ring
      linarith
    · by_cases h4 : n < 4 * a
      · have hsub : ({a, 2 * a, 3 * a} : Finset ℕ) ⊆ M := by
          intro x hx
          simp only [mem_insert, mem_singleton] at hx
          rcases hx with rfl | rfl | rfl
          · simpa using hM 1 le_rfl (by norm_num) (by omega)
          · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
          · simpa using hM 3 (by norm_num) (by norm_num) (by omega)
        have hsum : ∑ m ∈ ({a, 2 * a, 3 * a} : Finset ℕ), w8 n m =
            w8 n a + (w8 n (2 * a) + w8 n (3 * a)) := by
          rw [Finset.sum_insert (by simp; omega), Finset.sum_pair (by omega)]
        have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
        rw [hsum, w8_low (m := a) h2 h3 (by omega), w8_top (m := 2 * a) (by omega),
          w8_top (m := 3 * a) (by omega)] at hle
        push_cast at hle
        have hid : (1 : ℝ) / (a : ℝ) =
            1 / (6 * (a : ℝ)) + (1 / (2 * (a : ℝ)) + 1 / (3 * (a : ℝ))) := by
          field_simp
          ring
        linarith
      · by_cases h5 : n < 5 * a
        · have hsub : ({a, 2 * a, 3 * a, 4 * a} : Finset ℕ) ⊆ M := by
            intro x hx
            simp only [mem_insert, mem_singleton] at hx
            rcases hx with rfl | rfl | rfl | rfl
            · simpa using hM 1 le_rfl (by norm_num) (by omega)
            · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
            · simpa using hM 3 (by norm_num) (by norm_num) (by omega)
            · simpa using hM 4 (by norm_num) (by norm_num) (by omega)
          have hsum : ∑ m ∈ ({a, 2 * a, 3 * a, 4 * a} : Finset ℕ), w8 n m =
              w8 n a + (w8 n (2 * a) + (w8 n (3 * a) + w8 n (4 * a))) := by
            rw [Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
              Finset.sum_pair (by omega)]
          have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
          rw [hsum, w8_low (m := a) h2 h3 (by omega), w8_mid (m := 2 * a) (by omega) (by omega),
            w8_top (m := 3 * a) (by omega), w8_top (m := 4 * a) (by omega)] at hle
          push_cast at hle
          have hid : (1 : ℝ) / (a : ℝ) = 1 / (6 * (a : ℝ)) +
              (1 / (2 * (2 * (a : ℝ))) + (1 / (3 * (a : ℝ)) + 1 / (4 * (a : ℝ)))) := by
            field_simp
            ring
          linarith
        · by_cases h6 : n < 6 * a
          · have hsub : ({2 * a, 3 * a, 4 * a, 5 * a} : Finset ℕ) ⊆ M := by
              intro x hx
              simp only [mem_insert, mem_singleton] at hx
              rcases hx with rfl | rfl | rfl | rfl
              · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
              · simpa using hM 3 (by norm_num) (by norm_num) (by omega)
              · simpa using hM 4 (by norm_num) (by norm_num) (by omega)
              · simpa using hM 5 (by norm_num) (by norm_num) (by omega)
            have hsum : ∑ m ∈ ({2 * a, 3 * a, 4 * a, 5 * a} : Finset ℕ), w8 n m =
                w8 n (2 * a) + (w8 n (3 * a) + (w8 n (4 * a) + w8 n (5 * a))) := by
              rw [Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
                Finset.sum_pair (by omega)]
            have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
            rw [hsum, w8_mid (m := 2 * a) (by omega) (by omega), w8_top (m := 3 * a) (by omega),
              w8_top (m := 4 * a) (by omega), w8_top (m := 5 * a) (by omega)] at hle
            push_cast at hle
            have hid : (1 : ℝ) / (a : ℝ) ≤ 1 / (2 * (2 * (a : ℝ))) +
                (1 / (3 * (a : ℝ)) + (1 / (4 * (a : ℝ)) + 1 / (5 * (a : ℝ)))) := by
              field_simp
              norm_num
            linarith
          · by_cases h7 : n < 7 * a
            · have hodd : Odd a := hpar h6 h7
              have hsub : ({a, 2 * a, 3 * a, 4 * a, 5 * a, 6 * a} : Finset ℕ) ⊆ M := by
                intro x hx
                simp only [mem_insert, mem_singleton] at hx
                rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
                · simpa using hM 1 le_rfl (by norm_num) (by omega)
                · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 3 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 4 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 5 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 6 (by norm_num) (by norm_num) (by omega)
              have hsum : ∑ m ∈ ({a, 2 * a, 3 * a, 4 * a, 5 * a, 6 * a} : Finset ℕ), w8 n m =
                  w8 n a + (w8 n (2 * a) + (w8 n (3 * a) + (w8 n (4 * a) +
                    (w8 n (5 * a) + w8 n (6 * a))))) := by
                rw [Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
                  Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
                  Finset.sum_pair (by omega)]
              have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
              rw [hsum, w8_odd (m := a) h2 h3 (by omega) h6 h7 hodd,
                w8_low (m := 2 * a) (by omega) (by omega) (by omega),
                w8_mid (m := 3 * a) (by omega) (by omega), w8_top (m := 4 * a) (by omega),
                w8_top (m := 5 * a) (by omega), w8_top (m := 6 * a) (by omega)] at hle
              push_cast at hle
              have hid : (1 : ℝ) / (a : ℝ) = 2 / (15 * (a : ℝ)) +
                  (1 / (6 * (2 * (a : ℝ))) + (1 / (2 * (3 * (a : ℝ))) + (1 / (4 * (a : ℝ)) +
                    (1 / (5 * (a : ℝ)) + 1 / (6 * (a : ℝ)))))) := by
                field_simp
                ring
              linarith
            · have hsub : ({2 * a, 3 * a, 4 * a, 5 * a, 6 * a, 7 * a} : Finset ℕ) ⊆ M := by
                intro x hx
                simp only [mem_insert, mem_singleton] at hx
                rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
                · simpa using hM 2 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 3 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 4 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 5 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 6 (by norm_num) (by norm_num) (by omega)
                · simpa using hM 7 (by norm_num) (by norm_num) (by omega)
              have hsum : ∑ m ∈ ({2 * a, 3 * a, 4 * a, 5 * a, 6 * a, 7 * a} : Finset ℕ), w8 n m =
                  w8 n (2 * a) + (w8 n (3 * a) + (w8 n (4 * a) + (w8 n (5 * a) +
                    (w8 n (6 * a) + w8 n (7 * a))))) := by
                rw [Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
                  Finset.sum_insert (by simp; omega), Finset.sum_insert (by simp; omega),
                  Finset.sum_pair (by omega)]
              have hle := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => w8_nonneg n m)
              rw [hsum, w8_low (m := 2 * a) (by omega) (by omega) (by omega),
                w8_mid (m := 3 * a) (by omega) (by omega), w8_top (m := 4 * a) (by omega),
                w8_top (m := 5 * a) (by omega), w8_top (m := 6 * a) (by omega),
                w8_top (m := 7 * a) (by omega)] at hle
              push_cast at hle
              have hid : (1 : ℝ) / (a : ℝ) ≤ 1 / (6 * (2 * (a : ℝ))) +
                  (1 / (2 * (3 * (a : ℝ))) + (1 / (4 * (a : ℝ)) + (1 / (5 * (a : ℝ)) +
                    (1 / (6 * (a : ℝ)) + 1 / (7 * (a : ℝ)))))) := by
                field_simp
                norm_num
              linarith

/-- The total charge, over the integers that are not multiples of `8`, is at most `7 / 8`. -/
lemma mass_le (n : ℕ) (hn : 100000 ≤ n) :
    ∑ m ∈ (Icc 1 n).filter (fun m => m % 8 ≠ 0), w8 n m ≤ 7 / 8 := by
  set S1 := (Ioc (n / 2) n).filter (fun m => m % 8 ≠ 0) with hS1
  set S2 := (Ioc (n / 3) (n / 2)).filter (fun m => m % 8 ≠ 0) with hS2
  set S3 := (Ioc (n / 5) (n / 3)).filter (fun m => m % 8 ≠ 0) with hS3
  set S4 := (Ioc (n / 7) (n / 6)).filter Odd with hS4
  have hsub : S1 ∪ (S2 ∪ (S3 ∪ S4)) ⊆ (Icc 1 n).filter (fun m => m % 8 ≠ 0) := by
    intro m hm
    simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc] at hm
    rcases hm with ⟨⟨h1, h2⟩, h8'⟩ | ⟨⟨h1, h2⟩, h8'⟩ | ⟨⟨h1, h2⟩, h8'⟩ | ⟨⟨h1, h2⟩, ho⟩
    · exact mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, h2⟩, h8'⟩
    · exact mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, by omega⟩, h8'⟩
    · exact mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, by omega⟩, h8'⟩
    · refine mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
      intro h8d
      have hpar : m % 2 = 1 := Nat.odd_iff.mp ho
      omega
  have hzero : ∀ m ∈ (Icc 1 n).filter (fun m => m % 8 ≠ 0), m ∉ S1 ∪ (S2 ∪ (S3 ∪ S4)) →
      w8 n m = 0 := by
    intro m hm hnotin
    have hmI : m ∈ Icc 1 n := (mem_filter.mp hm).1
    have hmle : m ≤ n := (mem_Icc.mp hmI).2
    have hm8 : m % 8 ≠ 0 := (mem_filter.mp hm).2
    have hn1 : ¬ n < 2 * m := by
      intro hc
      apply hnotin
      simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc]
      exact Or.inl ⟨⟨by omega, hmle⟩, hm8⟩
    have hn2 : ¬ n < 3 * m := by
      intro hc
      apply hnotin
      simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc]
      exact Or.inr (Or.inl ⟨⟨by omega, by omega⟩, hm8⟩)
    have hn3 : ¬ n < 5 * m := by
      intro hc
      apply hnotin
      simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc]
      exact Or.inr (Or.inr (Or.inl ⟨⟨by omega, by omega⟩, hm8⟩))
    have hn4 : Odd m → n < 7 * m → n < 6 * m := by
      intro ho h7
      by_contra hcon
      apply hnotin
      simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc]
      exact Or.inr (Or.inr (Or.inr ⟨⟨by omega, by omega⟩, ho⟩))
    exact w8_zero hn1 hn2 hn3 hn4
  have hdisj1 : Disjoint S1 (S2 ∪ (S3 ∪ S4)) := by
    rw [Finset.disjoint_left]
    intro m hm1 hm2
    simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc] at hm1 hm2
    omega
  have hdisj2 : Disjoint S2 (S3 ∪ S4) := by
    rw [Finset.disjoint_left]
    intro m hm1 hm2
    simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc] at hm1 hm2
    omega
  have hdisj3 : Disjoint S3 S4 := by
    rw [Finset.disjoint_left]
    intro m hm1 hm2
    simp only [hS1, hS2, hS3, hS4, mem_union, mem_filter, mem_Ioc] at hm1 hm2
    omega
  have hsumU : ∑ m ∈ (Icc 1 n).filter (fun m => m % 8 ≠ 0), w8 n m =
      ∑ m ∈ S1 ∪ (S2 ∪ (S3 ∪ S4)), w8 n m :=
    (Finset.sum_subset hsub hzero).symm
  rw [hsumU, Finset.sum_union hdisj1, Finset.sum_union hdisj2, Finset.sum_union hdisj3]
  have hs1 : ∑ m ∈ S1, w8 n m = ∑ m ∈ S1, (1 : ℝ) / m := by
    apply Finset.sum_congr rfl
    intro m hm
    simp only [hS1, mem_filter, mem_Ioc] at hm
    exact w8_top (by omega)
  have hs2 : ∑ m ∈ S2, w8 n m = ∑ m ∈ S2, (1 : ℝ) / (2 * m) := by
    apply Finset.sum_congr rfl
    intro m hm
    simp only [hS2, mem_filter, mem_Ioc] at hm
    exact w8_mid (by omega) (by omega)
  have hs3 : ∑ m ∈ S3, w8 n m = ∑ m ∈ S3, (1 : ℝ) / (6 * m) := by
    apply Finset.sum_congr rfl
    intro m hm
    simp only [hS3, mem_filter, mem_Ioc] at hm
    exact w8_low (by omega) (by omega) (by omega)
  have hs4 : ∑ m ∈ S4, w8 n m = ∑ m ∈ S4, (2 : ℝ) / (15 * m) := by
    apply Finset.sum_congr rfl
    intro m hm
    rw [hS4] at hm
    obtain ⟨hmem, ho⟩ := mem_filter.mp hm
    simp only [mem_Ioc] at hmem
    exact w8_odd (by omega) (by omega) (by omega) (by omega) (by omega) ho
  rw [hs1, hs2, hs3, hs4]
  have hb1 : ∑ m ∈ S1, (1 : ℝ) / m ≤
      (7 / 8) * (Real.log n - Real.log (n / 2 : ℕ)) + 1 / (n / 2 : ℕ) :=
    not_dvd_eight_tail (n / 2) n (by omega) (by omega)
  have hb2 : ∑ m ∈ S2, (1 : ℝ) / (2 * m) ≤
      (1 / 2) * ((7 / 8) * (Real.log (n / 2 : ℕ) - Real.log (n / 3 : ℕ)) + 1 / (n / 3 : ℕ)) := by
    have hrew : ∑ m ∈ S2, (1 : ℝ) / (2 * m) = (1 / 2) * ∑ m ∈ S2, (1 : ℝ) / m := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro m _
      ring
    rw [hrew]
    linarith [not_dvd_eight_tail (n / 3) (n / 2) (by omega) (by omega)]
  have hb3 : ∑ m ∈ S3, (1 : ℝ) / (6 * m) ≤
      (1 / 6) * ((7 / 8) * (Real.log (n / 3 : ℕ) - Real.log (n / 5 : ℕ)) + 1 / (n / 5 : ℕ)) := by
    have hrew : ∑ m ∈ S3, (1 : ℝ) / (6 * m) = (1 / 6) * ∑ m ∈ S3, (1 : ℝ) / m := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro m _
      ring
    rw [hrew]
    linarith [not_dvd_eight_tail (n / 5) (n / 3) (by omega) (by omega)]
  have hb4 : ∑ m ∈ S4, (2 : ℝ) / (15 * m) ≤
      (2 / 15) * ((1 / ((n / 7 : ℕ) : ℝ) +
        (Real.log (n / 6 : ℕ) - Real.log (n / 7 : ℕ))) / 2) := by
    have hrew : ∑ m ∈ S4, (2 : ℝ) / (15 * m) = (2 / 15) * ∑ m ∈ S4, (1 : ℝ) / m := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro m _
      ring
    rw [hrew]
    have hodd :=
      OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1.odd_tail (n / 7) (n / 6)
        (by omega) (by omega)
    have hset : S4 = (Ioc (n / 7) (n / 6)).filter Odd := hS4
    rw [hset]
    linarith
  have hl1 : Real.log n - Real.log (n / 2 : ℕ) ≤ Real.log 2 + 1 / (n / 2 : ℕ) := by
    have h1 : n < 2 * (n / 2 + 1) := Nat.lt_mul_div_succ n (by omega)
    have h1R : (n : ℝ) < 2 * (((n / 2 : ℕ) : ℝ) + 1) := by exact_mod_cast h1
    exact log_sub_log_bound (a := n) (b := n / 2) (c := 2) (by omega) (by omega) (by norm_num) h1R
  have hl2 : Real.log (n / 2 : ℕ) - Real.log (n / 3 : ℕ) ≤ Real.log (3 / 2 : ℝ) + 1 / (n / 3 : ℕ) := by
    have h1 : 2 * (n / 2) ≤ n := Nat.mul_div_le n 2
    have h2 : n < 3 * (n / 3 + 1) := Nat.lt_mul_div_succ n (by omega)
    have h1R : (2 : ℝ) * ((n / 2 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h1
    have h2R : (n : ℝ) < 3 * (((n / 3 : ℕ) : ℝ) + 1) := by exact_mod_cast h2
    have hkey : ((n / 2 : ℕ) : ℝ) < (3 / 2 : ℝ) * (((n / 3 : ℕ) : ℝ) + 1) := by linarith
    exact log_sub_log_bound (a := n / 2) (b := n / 3) (c := 3 / 2) (by omega) (by omega)
      (by norm_num) hkey
  have hl3 : Real.log (n / 3 : ℕ) - Real.log (n / 5 : ℕ) ≤ Real.log (5 / 3 : ℝ) + 1 / (n / 5 : ℕ) := by
    have h1 : 3 * (n / 3) ≤ n := Nat.mul_div_le n 3
    have h2 : n < 5 * (n / 5 + 1) := Nat.lt_mul_div_succ n (by omega)
    have h1R : (3 : ℝ) * ((n / 3 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h1
    have h2R : (n : ℝ) < 5 * (((n / 5 : ℕ) : ℝ) + 1) := by exact_mod_cast h2
    have hkey : ((n / 3 : ℕ) : ℝ) < (5 / 3 : ℝ) * (((n / 5 : ℕ) : ℝ) + 1) := by linarith
    exact log_sub_log_bound (a := n / 3) (b := n / 5) (c := 5 / 3) (by omega) (by omega)
      (by norm_num) hkey
  have hl4 : Real.log (n / 6 : ℕ) - Real.log (n / 7 : ℕ) ≤ Real.log (7 / 6 : ℝ) + 1 / (n / 7 : ℕ) := by
    have h1 : 6 * (n / 6) ≤ n := Nat.mul_div_le n 6
    have h2 : n < 7 * (n / 7 + 1) := Nat.lt_mul_div_succ n (by omega)
    have h1R : (6 : ℝ) * ((n / 6 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h1
    have h2R : (n : ℝ) < 7 * (((n / 7 : ℕ) : ℝ) + 1) := by exact_mod_cast h2
    have hkey : ((n / 6 : ℕ) : ℝ) < (7 / 6 : ℝ) * (((n / 7 : ℕ) : ℝ) + 1) := by linarith
    exact log_sub_log_bound (a := n / 6) (b := n / 7) (c := 7 / 6) (by omega) (by omega)
      (by norm_num) hkey
  have hi1 : 1 / ((n / 2 : ℕ) : ℝ) ≤ 1 / 50000 :=
    one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast (by omega : 50000 ≤ n / 2))
  have hi2 : 1 / ((n / 3 : ℕ) : ℝ) ≤ 1 / 33333 :=
    one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast (by omega : 33333 ≤ n / 3))
  have hi3 : 1 / ((n / 5 : ℕ) : ℝ) ≤ 1 / 20000 :=
    one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast (by omega : 20000 ≤ n / 5))
  have hi4 : 1 / ((n / 7 : ℕ) : ℝ) ≤ 1 / 14285 :=
    one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast (by omega : 14285 ≤ n / 7))
  have hl2d := Real.log_two_lt_d9
  have hl32 := OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1_H2_R1.log_three_halves_lt
  have hl53 := OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1_H2_R1.log_five_thirds_lt
  have hl76 := log_seven_sixths_lt
  linarith

/-- The case `8 ∈ A`: the reciprocal sum is at most `1` once `n ≥ 100000`. -/
lemma eight_mem_le_one (n : ℕ) (hn : 100000 ≤ n) (A : Finset ℕ) (hA : Erdos542.IsLcmFree n A)
    (h8 : 8 ∈ A) : ∑ a ∈ A, (1 : ℝ) / a ≤ 1 := by
  obtain ⟨hAsub, hpair⟩ := hA
  have hmem : ∀ a ∈ A, 1 ≤ a ∧ a ≤ n := fun a ha => mem_Icc.mp (hAsub ha)
  have hprop : ∀ a ∈ A.erase 8, 1 ≤ a ∧ a ≤ n ∧ n < 8 * a := by
    intro a ha
    obtain ⟨hne, haA⟩ := mem_erase.mp ha
    obtain ⟨ha1, haN⟩ := hmem a haA
    have hlcm : n < Nat.lcm 8 a := hpair h8 haA (Ne.symm hne)
    have hd : Nat.lcm 8 a ∣ 8 * a := Nat.lcm_dvd (dvd_mul_right 8 a) (dvd_mul_left a 8)
    have hle := Nat.le_of_dvd (by omega) hd
    exact ⟨ha1, haN, by omega⟩
  have hpar : ∀ a ∈ A.erase 8, ¬ n < 6 * a → n < 7 * a → Odd a := by
    intro a ha h6 h7
    by_contra hnot
    obtain ⟨hne, haA⟩ := mem_erase.mp ha
    have hlcm : n < Nat.lcm 8 a := hpair h8 haA (Ne.symm hne)
    have h2dvd : 2 ∣ a := Nat.dvd_of_mod_eq_zero (Nat.not_odd_iff.mp hnot)
    have hmult : (8 : ℕ) ∣ 4 * a := by
      obtain ⟨b, hb⟩ := h2dvd
      exact ⟨b, by rw [hb]; ring⟩
    have hdvd : Nat.lcm 8 a ∣ 4 * a := Nat.lcm_dvd hmult (dvd_mul_left a 4)
    have hle : Nat.lcm 8 a ≤ 4 * a := Nat.le_of_dvd (by omega) hdvd
    omega
  let M : ℕ → Finset ℕ := fun a => ((Icc 1 7).image (fun j => j * a)).filter (· ≤ n)
  have hMmem : ∀ a j : ℕ, 1 ≤ j → j ≤ 7 → j * a ≤ n → j * a ∈ M a := by
    intro a j hj1 hj7 hjn
    simp only [M, mem_filter, mem_image, mem_Icc]
    exact ⟨⟨j, ⟨hj1, hj7⟩, rfl⟩, hjn⟩
  have hM_sub : ∀ a ∈ A.erase 8, M a ⊆ (Icc 1 n).filter (fun m => m % 8 ≠ 0) := by
    intro a ha m hm
    obtain ⟨ha1, _, _⟩ := hprop a ha
    obtain ⟨hne, haA⟩ := mem_erase.mp ha
    simp only [M, mem_filter, mem_image, mem_Icc] at hm
    obtain ⟨⟨j, ⟨hj1, hj7⟩, rfl⟩, hmn⟩ := hm
    have hja : 1 ≤ j * a := by
      have hpos : 0 < j * a := Nat.mul_pos (by omega) (by omega)
      omega
    refine mem_filter.mpr ⟨mem_Icc.mpr ⟨hja, hmn⟩, ?_⟩
    intro hmod
    have hd8 : 8 ∣ j * a := Nat.dvd_of_mod_eq_zero hmod
    have hlcm_dvd : Nat.lcm 8 a ∣ j * a := Nat.lcm_dvd hd8 (dvd_mul_left a j)
    have hpos : 0 < j * a := Nat.mul_pos (by omega) (by omega)
    have hle := Nat.le_of_dvd hpos hlcm_dvd
    have hlcm : n < Nat.lcm 8 a := hpair h8 haA (Ne.symm hne)
    omega
  have hM_disj : (A.erase 8 : Set ℕ).PairwiseDisjoint M := by
    intro a ha b hb hab
    change Disjoint (M a) (M b)
    rw [Finset.disjoint_left]
    intro m hma hmb
    simp only [M, mem_filter, mem_image, mem_Icc] at hma hmb
    obtain ⟨⟨ja, ⟨hja1, _⟩, rfl⟩, _⟩ := hma
    obtain ⟨⟨jb, ⟨hjb1, _⟩, hjb⟩, _⟩ := hmb
    have haA : a ∈ A := (mem_erase.mp ha).2
    have hbA : b ∈ A := (mem_erase.mp hb).2
    have ha1 : 1 ≤ a := (hmem a haA).1
    have hpos : 0 < ja * a := Nat.mul_pos (by omega) (by omega)
    have hd : Nat.lcm a b ∣ ja * a :=
      Nat.lcm_dvd (dvd_mul_left a ja) (hjb ▸ dvd_mul_left b jb)
    have hle := Nat.le_of_dvd hpos hd
    have hlcm := hpair haA hbA hab
    omega
  have hM_cover : ∀ a ∈ A.erase 8, (1 : ℝ) / a ≤ ∑ m ∈ M a, w8 n m := by
    intro a ha
    obtain ⟨ha1, haN, ha8⟩ := hprop a ha
    exact cover_step n a ha1 haN ha8 (M a) (fun j h1 h2 h3 => hMmem a j h1 h2 h3)
      (fun h6 h7 => hpar a ha h6 h7)
  have hbiUnion : (A.erase 8).biUnion M ⊆ (Icc 1 n).filter (fun m => m % 8 ≠ 0) :=
    Finset.biUnion_subset.mpr hM_sub
  have hsum_erase : ∑ a ∈ A.erase 8, (1 : ℝ) / a ≤
      ∑ m ∈ (Icc 1 n).filter (fun m => m % 8 ≠ 0), w8 n m := by
    calc ∑ a ∈ A.erase 8, (1 : ℝ) / a
        ≤ ∑ a ∈ A.erase 8, ∑ m ∈ M a, w8 n m := Finset.sum_le_sum hM_cover
      _ = ∑ m ∈ (A.erase 8).biUnion M, w8 n m := (Finset.sum_biUnion hM_disj).symm
      _ ≤ ∑ m ∈ (Icc 1 n).filter (fun m => m % 8 ≠ 0), w8 n m :=
          Finset.sum_le_sum_of_subset_of_nonneg hbiUnion (fun m _ _ => w8_nonneg n m)
  have hmass := mass_le n hn
  have hsplitA : ∑ a ∈ A, (1 : ℝ) / a = 1 / 8 + ∑ a ∈ A.erase 8, (1 : ℝ) / a := by
    rw [← Finset.add_sum_erase A _ h8]
    norm_num
  linarith

end OMA

open OMA in
theorem OMA.solution : OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H2_R1_H2_R1.H1 := by
  refine ⟨fun n => if n < 100000 then (n : ℝ) else 0, ?_, ?_⟩
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 100000] with n hn
    simp [show ¬ n < 100000 by omega]
  · intro n A hA h8
    by_cases hn : n < 100000
    · simp only [hn, if_true]
      have hcard : A.card ≤ n := by
        have := Finset.card_le_card hA.1
        simpa using this
      have hterm : ∀ a ∈ A, (1 : ℝ) / a ≤ 1 := by
        intro a ha
        have h1 : (1 : ℝ) ≤ a := by exact_mod_cast (Finset.mem_Icc.mp (hA.1 ha)).1
        rw [div_le_one (by linarith)]
        exact h1
      have hs := Finset.sum_le_sum hterm
      simp only [Finset.sum_const, nsmul_eq_mul, mul_one] at hs
      have hc : (A.card : ℝ) ≤ n := by exact_mod_cast hcard
      linarith
    · simp only [hn, if_false, add_zero]
      exact eight_mem_le_one n (by omega) A hA h8
