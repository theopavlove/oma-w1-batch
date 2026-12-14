import OMAReductions.R_Erdos323_erdos_323_parts_i_R1_H2_R1

-- Reduction Erdos323.erdos_323.parts.i.R1.H2.R1.H1.R1 of step Erdos323.erdos_323.parts.i.R1.H2.R1.H1
-- Credit: @theopavlove

namespace OMA.R_Erdos323_erdos_323_parts_i_R1_H2_R1_H1_R1

open Filter Asymptotics Finset

/- Count collisions within each fibre, keeping the positions of a common
summand fixed in the first problem. After cancelling this summand one
faces only k-1 powers per side. The second problem counts collisions with
no cancellable summands. Both estimates concern only exceptional levels
and only a single threshold at a time; no pointwise divisor bound is used. -/

def H1 : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∀ δ : ℝ, 0 < δ → ∀ᶠ N : ℕ in atTop,
    let F := fun l : ℕ =>
      ((Fintype.piFinset fun _ : Fin k => Icc 1 N).filter
        (fun v => ∑ i, v i ^ k ≤ N)).filter (fun v => ∑ i, v i ^ k = l)
    ∀ i j : Fin k, ∀ t : ℕ, (N : ℝ) ^ δ ≤ (t : ℝ) →
      (t : ℝ) * ((Icc 1 N).filter (fun l => t ≤
        (((F l) ×ˢ (F l)).filter (fun p => p.1 i = p.2 j)).card)).card ≤
          (N : ℝ) ^ (1 + δ)

def H2 : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∀ δ : ℝ, 0 < δ → ∀ᶠ N : ℕ in atTop,
    let F := fun l : ℕ =>
      ((Fintype.piFinset fun _ : Fin k => Icc 1 N).filter
        (fun v => ∑ i, v i ^ k ≤ N)).filter (fun v => ∑ i, v i ^ k = l)
    ∀ t : ℕ, (N : ℝ) ^ δ ≤ (t : ℝ) →
      (t : ℝ) * ((Icc 1 N).filter (fun l => t ≤
        (((F l) ×ˢ (F l)).filter (fun p => ∀ i j, p.1 i ≠ p.2 j)).card)).card ≤
          (N : ℝ) ^ (1 + δ)

-- Source: https://github.com/lefttosolve2/open-math-agents/blob/24d7486b23ef7f750e801a3fea6663daa560cf3c/proofs/Erdos377.erdos_377.variants.ub.R1.H2.lean#L4249-L4267 (via LTS Wiki)
lemma sum_inv_le_one_add_log {M : ℕ} (hM : 1 ≤ M) :
    ∑ k ∈ Icc 1 M, (1 : ℝ) / (k : ℝ) ≤ 1 + Real.log (M : ℝ) := by
  induction M with
  | zero => omega
  | succ m ih =>
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · simp
    · have hIcc : Icc 1 (m + 1) = insert (m + 1) (Icc 1 m) := by
        ext x; simp only [mem_Icc, mem_insert]; omega
      rw [hIcc, sum_insert (by simp)]
      have hstep : (1 : ℝ) / ((m + 1 : ℕ) : ℝ) ≤ Real.log ((m + 1 : ℕ) : ℝ) - Real.log (m : ℝ) := by
        have hmpos : (0 : ℝ) < m := by exact_mod_cast hm
        have hm1pos : (0 : ℝ) < ((m + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < m + 1)
        have hlog := Real.log_le_sub_one_of_pos (div_pos hmpos hm1pos)
        rw [Real.log_div hmpos.ne' hm1pos.ne'] at hlog
        have hsub : (m : ℝ) / ((m + 1 : ℕ) : ℝ) - 1 = -(1 / ((m + 1 : ℕ) : ℝ)) := by
          push_cast; field_simp [hm1pos.ne']; ring
        linarith
      linarith [ih hm]

lemma weak_sum {N : ℕ} (hN : 1 ≤ N) {δ : ℝ} (hd : 0 < δ) (g : ℕ → ℕ)
    (h : ∀ t : ℕ, (N : ℝ) ^ δ ≤ (t : ℝ) →
      (t : ℝ) * ((Icc 1 N).filter (fun l => t ≤ g l)).card ≤ (N : ℝ) ^ (1 + δ)) :
    (↑(∑ l ∈ Icc 1 N, g l) : ℝ) ≤
      (1 + (1 + δ) / δ) * (N : ℝ) ^ (1 + δ + δ) := by
  have n1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have pn : (0 : ℝ) < N := by linarith
  let X := (N : ℝ) ^ (1 + δ)
  let M := ⌊X⌋₊
  have x1 : 1 ≤ X := Real.one_le_rpow n1 (by positivity)
  have m1 : 1 ≤ M := Nat.le_floor (by simpa using x1)
  have upper (t : ℕ) :
      (t : ℝ) * ((Icc 1 N).filter (fun l => t ≤ g l)).card ≤ X := by
    by_cases ht : (N : ℝ) ^ δ ≤ (t : ℝ)
    · exact h t ht
    have c : ((Icc 1 N).filter (fun l => t ≤ g l)).card ≤ N :=
      (card_filter_le _ _).trans (by simp [Nat.card_Icc])
    have cr : (((Icc 1 N).filter (fun l => t ≤ g l)).card : ℝ) ≤ N := by exact_mod_cast c
    calc
      _ ≤ (N : ℝ) ^ δ * (N : ℝ) :=
        mul_le_mul (le_of_not_ge ht) cr (by positivity) (by positivity)
      _ = X := by rw [show X = _ from Real.rpow_add pn 1 δ, Real.rpow_one, mul_comm]
  have bound (l : ℕ) (hl : l ∈ Icc 1 N) : g l ≤ M := by
    apply Nat.le_floor
    have one : 1 ≤ ((Icc 1 N).filter (fun j => g l ≤ g j)).card :=
      card_pos.mpr ⟨l,mem_filter.mpr ⟨hl,le_rfl⟩⟩
    exact (le_mul_of_one_le_right (Nat.cast_nonneg _) (by exact_mod_cast one)).trans (upper (g l))
  have layers : ∑ l ∈ Icc 1 N, g l =
      ∑ t ∈ Icc 1 M, ((Icc 1 N).filter (fun l => t ≤ g l)).card := by
    have term : ∀ l ∈ Icc 1 N, g l = ∑ t ∈ Icc 1 M, if t ≤ g l then 1 else 0 := by
      intro l hl
      rw [← card_filter]
      have eq : ((Icc 1 M).filter fun t => t ≤ g l) = Icc 1 (g l) := by
        have := bound l hl
        ext t
        simp only [mem_filter, mem_Icc]
        omega
      rw [eq, Nat.card_Icc]; omega
    rw [sum_congr rfl term, sum_comm]
    exact sum_congr rfl fun t _ => (card_filter _ _).symm
  have logM : 1 + Real.log (M : ℝ) ≤ (1 + (1 + δ) / δ) * (N : ℝ) ^ δ := by
    have hm : (0 : ℝ) < M := by exact_mod_cast m1
    have lt := Real.log_le_log hm (Nat.floor_le (show 0 ≤ X by linarith))
    unfold X at lt
    rw [Real.log_rpow pn] at lt
    have l := mul_le_mul_of_nonneg_left (Real.log_natCast_le_rpow_div N hd)
      (show (0 : ℝ) ≤ 1 + δ by positivity)
    calc
      _ ≤ (N : ℝ) ^ δ + (1 + δ) * ((N : ℝ) ^ δ / δ) :=
        add_le_add (Real.one_le_rpow n1 hd.le) (lt.trans l)
      _ = _ := by ring
  rw [layers, Nat.cast_sum]
  calc
    _ ≤ ∑ t ∈ Icc 1 M, X * (1 / (t : ℝ)) := by
      apply sum_le_sum
      intro t ht
      have pt : (0 : ℝ) < t := by exact_mod_cast (mem_Icc.mp ht).1
      rw [← mul_div_assoc, mul_one, le_div_iff₀ pt, mul_comm]
      exact upper t
    _ ≤ X * ((1 + (1 + δ) / δ) * (N : ℝ) ^ δ) := by
      rw [← mul_sum]
      exact mul_le_mul_of_nonneg_left ((sum_inv_le_one_add_log m1).trans logM) (by linarith)
    _ = _ := by
      rw [Real.rpow_add pn (1 + δ) δ]
      unfold X
      ring

lemma partition_pairs {k : ℕ} (F : Finset (Fin k → ℕ)) :
    F.card ^ 2 ≤ ((F ×ˢ F).filter (fun p => ∀ i j, p.1 i ≠ p.2 j)).card +
      ∑ a : Fin k × Fin k, ((F ×ˢ F).filter (fun p => p.1 a.1 = p.2 a.2)).card := by
  let C := fun a : Fin k × Fin k => (F ×ˢ F).filter (fun p => p.1 a.1 = p.2 a.2)
  let D := (F ×ˢ F).filter (fun p => ∀ i j, p.1 i ≠ p.2 j)
  have sub : F ×ˢ F ⊆ D ∪ univ.biUnion C := by
    intro p hp
    by_cases h : ∀ i j, p.1 i ≠ p.2 j
    · exact mem_union_left _ (mem_filter.mpr ⟨hp,h⟩)
    push Not at h
    obtain ⟨i,j,hij⟩ := h
    exact mem_union_right _ (mem_biUnion.mpr ⟨(i,j),mem_univ _,mem_filter.mpr ⟨hp,hij⟩⟩)
  rw [sq, ← card_product]
  exact (card_le_card sub).trans ((card_union_le _ _).trans (Nat.add_le_add_left card_biUnion_le _))

set_option maxHeartbeats 800000 in
theorem main : H1 → H2 → OMA.R_Erdos323_erdos_323_parts_i_R1_H2_R1.H1 := by
  intro h₁ h₂ k hk ε hε
  let δ := ε / 2
  have hd : 0 < δ := half_pos hε
  let C := 1 + (1 + δ) / δ
  rw [isBigO_iff]
  refine ⟨(1 + (Fintype.card (Fin k × Fin k) : ℝ)) * C, ?_⟩
  filter_upwards [h₁ k hk δ hd, h₂ k hk δ hd, eventually_ge_atTop 1] with N hA hB hn
  let F := fun l : ℕ =>
    ((Fintype.piFinset fun _ : Fin k => Icc 1 N).filter
      (fun v => ∑ i, v i ^ k ≤ N)).filter (fun v => ∑ i, v i ^ k = l)
  let A := fun (a : Fin k × Fin k) (l : ℕ) =>
    ((F l ×ˢ F l).filter (fun p => p.1 a.1 = p.2 a.2)).card
  let B := fun l => ((F l ×ˢ F l).filter (fun p => ∀ i j, p.1 i ≠ p.2 j)).card
  have bound : ∑ l ∈ Icc 1 N, (F l).card ^ 2 ≤
      (∑ l ∈ Icc 1 N, B l) + ∑ a, ∑ l ∈ Icc 1 N, A a l := by
    rw [sum_comm (s := (univ : Finset (Fin k × Fin k))), ← sum_add_distrib]
    exact sum_le_sum fun l _ => partition_pairs (F l)
  have ha (a : Fin k × Fin k) := weak_sum hn hd (A a) (hA a.1 a.2)
  have hb := weak_sum hn hd B hB
  rw [Real.norm_of_nonneg (Nat.cast_nonneg _), Real.norm_of_nonneg (Real.rpow_nonneg (Nat.cast_nonneg _) _)]
  refine le_trans (Nat.cast_le.mpr bound) ?_
  rw [Nat.cast_add, Nat.cast_sum (s := (univ : Finset (Fin k × Fin k)))]
  refine (add_le_add hb (sum_le_sum fun a _ => ha a)).trans ?_
  rw [sum_const, card_univ, nsmul_eq_mul, show 1 + δ + δ = 1 + ε by unfold δ; ring]
  unfold C
  exact le_of_eq (by ring)

end OMA.R_Erdos323_erdos_323_parts_i_R1_H2_R1_H1_R1
