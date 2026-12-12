import OMAReductions.R_Erdos400_erdos_400_parts_i_R1_H2_R1

-- Reduction Erdos400.erdos_400.parts.i.R1.H2.R1.H2.R1 of step Erdos400.erdos_400.parts.i.R1.H2.R1.H2
-- Credit: @theopavlove

/-!
# Binary-weight truncation of large-prime obstructions

For x < 2^L, the number of integers below 2^L having at least b ones
in binary is at most 3^L / 2^b (exponential moment). At a high lost level
there is such a coordinate a. A prime obstruction above √x is determined
by a and its tiny residue, since a − (a % p) has at most one such prime
divisor. For very large p, n/p is small as well, so we can count n by
an injection into a product of four small sets.

H1 is a density-one lower bound: the threshold k floor(2L/3) − s₂(n)
is below the coefficient in Li, arXiv:2606.23661, for normal binary digit
sums, even at k=2. H2 concerns only obstructions at intermediate primes.
H3 is elementary growth: log₂ 3 − 2/3 + 1/13 < 1, and log L = o(L).
-/

namespace OMA.R_Erdos400_erdos_400_parts_i_R1_H2_R1_H2_R1

open Nat Finset
open scoped Classical

private lemma countHeavy (S W : Finset ℕ) (X T Q : ℕ)
    (h : ∀ n ∈ S, ∃ a p : ℕ, a ∈ W ∧ a ≤ X ∧ p.Prime ∧ X < p^2 ∧
      a % p < a ∧ a % p < T ∧ p - n % p ≤ T ∧ n / p ≤ Q) :
    S.card ≤ W.card * T * (T+1) * (Q+1) := by
  classical
  choose! a p H using h
  let f (n : ℕ) := (((a n, a n % p n), p n - n % p n), n / p n)
  let R := ((W ×ˢ range T) ×ˢ range (T+1)) ×ˢ range (Q+1)
  have hm : Set.MapsTo f S R := by
    intro n hn
    obtain ⟨hw,_,_,_,_,ha,hb,hc⟩ := H n hn
    simp only [f, R, mem_coe, mem_product, mem_range]
    exact ⟨⟨⟨hw,ha⟩,by omega⟩,by omega⟩
  have hi : (S : Set ℕ).InjOn f := by
    intro n hn m hm e
    simp only [f, Prod.mk.injEq] at e
    obtain ⟨⟨⟨he,hu⟩,hj⟩,hq⟩ := e
    obtain ⟨_,hax,hp,hx,ha,_⟩ := H n hn
    obtain ⟨_,_,hp',hx',_,_⟩ := H m hm
    have ep : p n = p m := by
      by_contra hne
      have u : p n ∣ a n - a n % p n :=
        ⟨a n / p n, by have := mod_add_div (a n) (p n); omega⟩
      have v : p m ∣ a n - a n % p n := by
        rw [hu, he]
        exact ⟨a m / p m, by have := mod_add_div (a m) (p m); omega⟩
      have l := Nat.le_of_dvd (Nat.sub_pos_of_lt ha)
        (((coprime_primes hp hp').mpr hne).mul_dvd_of_dvd_of_dvd u v)
      rw [sq] at hx hx'
      rcases le_total (p n) (p m) with h|h
      · have := Nat.mul_le_mul_left (p n) h
        omega
      · have := Nat.mul_le_mul_right (p m) h
        omega
    rw [ep] at hj hq
    have hn' := mod_add_div n (p m)
    rw [hq] at hn'
    have := mod_add_div m (p m)
    have := mod_lt n hp'.pos
    have := mod_lt m hp'.pos
    omega
  simpa [R] using card_le_card_of_injOn f hm hi

private lemma countOnes (L b : ℕ) (W : Finset ℕ)
    (h : ∀ a ∈ W, a < 2^L ∧ b ≤ (digits 2 a).sum) :
    W.card * 2^b ≤ 3^L := by
  let w (a : ℕ) := 2^(digits 2 a).sum
  have pair (n : ℕ) : w (2*n) + w (2*n+1) = 3*w n := by
    have ev : w (2*n) = w n := by
      by_cases hn : n = 0
      · subst n; rfl
      simp [w, digits_base_mul (by decide : 1 < 2) (Nat.pos_of_ne_zero hn)]
    rw [ev, Nat.add_comm (2*n), show w (1+2*n) = 2*w n by
      dsimp only [w]
      rw [digits_add 2 (by decide) 1 n (by decide) (Or.inl (by decide)), List.sum_cons, pow_add, pow_one]]
    omega
  have dbl (n : ℕ) : ∑ a ∈ range (2*n), w a = 3 * ∑ a ∈ range n, w a := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.mul_succ, sum_range_succ, sum_range_succ, sum_range_succ, ih, add_assoc,
        pair, Nat.mul_add]
  have tot (l : ℕ) : ∑ a ∈ range (2^l), w a = 3^l := by
    induction l with
    | zero => simp [w]
    | succ l ih => rw [Nat.pow_succ', dbl, ih, Nat.pow_succ']
  calc
    _ = ∑ _a ∈ W, 2^b := by simp
    _ ≤ ∑ a ∈ W, w a := sum_le_sum fun a ha =>
      Nat.pow_le_pow_right (by decide) (h a ha).2
    _ ≤ ∑ a ∈ range (2^L), w a := sum_le_sum_of_subset
      fun a ha => mem_range.mpr (h a ha).1
    _ = _ := tot _

private lemma digitCap (a L : ℕ) (h : a < 2^L) : (digits 2 a).sum ≤ L := by
  have aux (l : List ℕ) (hl : ∀ d ∈ l, d < 2) : l.sum ≤ l.length := by
    induction l with
    | nil => simp
    | cons x l ih =>
      have := hl x (by simp)
      have := ih (fun d hd => hl d (by simp [hd]))
      rw [List.sum_cons, List.length_cons]
      omega
  exact (aux _ fun _ hd => digits_lt_base (by decide) hd).trans
    ((digits_length_le_iff (by decide : 1 < 2) a).mpr h)

private lemma digitsBudget {k n t : ℕ} {a : Fin k → ℕ}
    (he : n+t = ∑ i, a i)
    (h : ∑ i, ((a i)!).factorization 2 ≤ (n !).factorization 2) :
    t + (digits 2 n).sum ≤ ∑ i, (digits 2 (a i)).sum := by
  have eq (u : ℕ) : (u !).factorization 2 + (digits 2 u).sum = u := by
    have h' := sub_one_mul_factorization_factorial (n := u) prime_two
    simp only [show 2-1 = (1:ℕ) by decide, one_mul] at h'
    have := digit_sum_le 2 u
    omega
  have e := sum_congr (s₁ := univ) rfl (fun i _ => eq (a i))
  rw [sum_add_distrib] at e
  change n + t = univ.sum a at he
  have := eq n
  omega

private lemma charge (I B S : Finset ℕ) (T : ℕ) (U V : ℕ → Finset ℕ)
    (hT : ∀ n ∈ I, (U n).card ≤ T)
    (hok : ∀ n ∈ I, n ∉ B → n ∉ S → U n ⊆ V n) :
    (∑ n ∈ I, (U n).card) ≤ (∑ n ∈ I, (V n).card) + B.card*T + S.card*T := by
  have part (A : Finset ℕ) : (∑ n ∈ I, if n ∈ A then T else 0) ≤ A.card*T := by
    rw [← sum_filter, sum_const, smul_eq_mul]
    exact Nat.mul_le_mul_right T (card_le_card fun _ hn => (mem_filter.mp hn).2)
  refine le_trans ?_ (Nat.add_le_add (Nat.add_le_add_left (part B) _) (part S))
  rw [← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum fun n hn => ?_
  have bound := hT n hn
  by_cases hb : n ∈ B
  · rw [if_pos hb]; omega
  by_cases hs : n ∈ S
  · rw [if_pos hs]; omega
  have := card_le_card (hok n hn hb hs)
  omega

/-- Low levels and atypical n. Only a lower bound for the true maximum is needed. -/
def H1 : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ m : ℕ, 1 ≤ m → ∃ X : ℕ, 2 ≤ X ∧ ∀ x : ℕ, X ≤ x →
    let L := Nat.log 2 x + 1
    let b := 2 * L / 3
    let T := k * (L + 4)
    let candidate (n t : ℕ) (a : Fin k → ℕ) : Prop :=
      (∀ i, a i ≤ n) ∧ n + t = ∑ i, a i ∧
      ∀ p : ℕ, p.Prime → p ^ 2 ≤ n →
        (∑ i, ((a i)!).factorization p) ≤ (n !).factorization p
    let good (n : ℕ) := 4 ≤ n ∧ ∀ t ∈ Icc 1 (k*b - (digits 2 n).sum),
      ∃ a, candidate n t a ∧ ∀ p : ℕ, p.Prime → n < p^2 →
        n % p + t < p + ∑ i, a i % p
    (m : ℝ) * ((((Icc 1 x).filter fun n => ¬good n).card * T : ℕ) : ℝ)
      ≤ (x : ℝ) * Real.log x

/-- Residual loss count when p² ≤ x or p ≤ x/2^floor(L/13). -/
def H2 : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ m : ℕ, 1 ≤ m → ∃ X : ℕ, 2 ≤ X ∧ ∀ x : ℕ, X ≤ x →
    let L := Nat.log 2 x + 1
    let Q := 2 ^ (L / 13)
    let candidate (n t : ℕ) (a : Fin k → ℕ) : Prop :=
      (∀ i, a i ≤ n) ∧ n + t = ∑ i, a i ∧
      ∀ p : ℕ, p.Prime → p ^ 2 ≤ n →
        (∑ i, ((a i)!).factorization p) ≤ (n !).factorization p
    let levels (n : ℕ) := (Icc 1 (k * n)).filter fun t => ∃ a, candidate n t a
    let medium (n t : ℕ) := ∀ a, candidate n t a →
      ∃ p : ℕ, p.Prime ∧ n < p ^ 2 ∧ (p^2 ≤ x ∨ Q ≤ x/p) ∧
        p + (∑ i, a i % p) ≤ n % p + t
    (m : ℝ) * ((∑ n ∈ Icc 1 x, ((levels n).filter (medium n)).card : ℕ) : ℝ)
      ≤ (x : ℝ) * Real.log x

/-- Pure numerical growth, independent of factorials, primes and obstructions. -/
def H3 : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ m : ℕ, 1 ≤ m → ∃ X : ℕ, 2 ≤ X ∧ ∀ x : ℕ, X ≤ x →
    let L := Nat.log 2 x + 1
    let b := 2 * L / 3
    let T := k * (L + 4)
    let Q := 2 ^ (L / 13)
    (∀ a : ℕ, a < T → (digits 2 a).sum < b) ∧
    (m : ℝ) * (((3^L / 2^b) * T * (T+1) * (Q+1) * T : ℕ) : ℝ)
      ≤ (x : ℝ) * Real.log x

set_option maxHeartbeats 2400000 in
theorem main : H1 → H2 → H3 → OMA.R_Erdos400_erdos_400_parts_i_R1_H2_R1.H2 := by
  intro h1 h2 h3 k hk candidate levels obstructed losses m hm
  have hm' : 1 ≤ 3*m := by omega
  obtain ⟨x₁,hx₁,e₁⟩ := h1 k hk (3*m) hm'
  obtain ⟨x₂,hx₂,e₂⟩ := h2 k hk (3*m) hm'
  obtain ⟨x₃,hx₃,e₃⟩ := h3 k hk (3*m) hm'
  refine ⟨max x₁ (max x₂ x₃), by omega, ?_⟩
  intro x hx
  let L := Nat.log 2 x + 1
  let b := 2 * L / 3
  let T := k * (L + 4)
  let Q := 2 ^ (L / 13)
  let good (n : ℕ) := 4 ≤ n ∧ ∀ t ∈ Icc 1 (k*b - (digits 2 n).sum),
    ∃ a, candidate n t a ∧ ∀ p : ℕ, p.Prime → n < p^2 →
      n % p + t < p + ∑ i, a i % p
  let medium (n t : ℕ) := ∀ a, candidate n t a →
    ∃ p : ℕ, p.Prime ∧ n < p ^ 2 ∧ (p^2 ≤ x ∨ Q ≤ x/p) ∧
      p + (∑ i, a i % p) ≤ n % p + t
  let I := Icc 1 x
  let B := I.filter fun n => ¬good n
  let U (n : ℕ) := (levels n).filter (obstructed n)
  let V (n : ℕ) := (levels n).filter (medium n)
  let W := (range (2^L)).filter fun a => b ≤ (digits 2 a).sum
  let S := I.filter fun n => ∃ a p : ℕ, a ∈ W ∧ a ≤ x ∧ p.Prime ∧ x < p^2 ∧
    a % p < a ∧ a % p < T ∧ p - n % p ≤ T ∧ n / p ≤ Q
  let R := (3^L / 2^b) * T * (T+1) * (Q+1)
  have E1 : ((3*m : ℕ) : ℝ) * ((B.card*T : ℕ) : ℝ) ≤ (x : ℝ) * Real.log x :=
    e₁ x (by omega)
  have E2 : ((3*m : ℕ) : ℝ) * ((∑ n ∈ I, (V n).card : ℕ) : ℝ) ≤ (x : ℝ) * Real.log x :=
    e₂ x (by omega)
  have E3 : (∀ a : ℕ, a < T → (digits 2 a).sum < b) ∧
      ((3*m : ℕ) : ℝ) * ((R*T : ℕ) : ℝ) ≤ (x : ℝ) * Real.log x :=
    e₃ x (by omega)
  have hW : W.card ≤ 3^L / 2^b := by
    apply (Nat.le_div_iff_mul_le (by positivity : 0 < 2^b)).mpr
    apply countOnes
    intro a ha
    exact ⟨mem_range.mp (mem_filter.mp ha).1, (mem_filter.mp ha).2⟩
  have hS : S.card ≤ R := by
    refine (countHeavy S W x T Q (fun n hn => (mem_filter.mp hn).2)).trans ?_
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hW))
  have hxL : x < 2^L := Nat.lt_pow_succ_log_self (by decide) _
  have hT (n : ℕ) (hn : n ∈ I) (t : ℕ) (ht : t ∈ levels n) : t ≤ T := by
    obtain ⟨ht',a,ha⟩ := mem_filter.mp ht
    by_cases h4 : 4 ≤ n
    · have hh := digitsBudget ha.2.1 (ha.2.2 2 prime_two h4)
      have hu : (∑ i, (digits 2 (a i)).sum) ≤ k * (L+4) := by
        have h := sum_le_sum (s := univ) (fun i => fun _ =>
          (digitCap (a i) L ((ha.1 i).trans_lt ((mem_Icc.mp hn).2.trans_lt hxL))).trans
            (show L ≤ L+4 by omega))
        simpa using h
      exact (Nat.le_add_right _ _).trans (hh.trans hu)
    · exact (mem_Icc.mp ht').2.trans (Nat.mul_le_mul_left _ (by omega))
  have cardU (n : ℕ) (hn : n ∈ I) : (U n).card ≤ T := by
    have hsub : U n ⊆ Icc 1 T := fun t ht => by
      have hl := (mem_filter.mp ht).1
      exact mem_Icc.mpr ⟨(mem_Icc.mp (mem_filter.mp hl).1).1, hT n hn t hl⟩
    simpa using card_le_card hsub
  have sub (n : ℕ) (hn : n ∈ I) (hb : n ∉ B) (hs : n ∉ S) : U n ⊆ V n := by
    have hg : good n := by
      by_contra h
      exact hb (mem_filter.mpr ⟨hn, h⟩)
    intro t ht
    obtain ⟨hl,ho⟩ := mem_filter.mp ht
    have cap := hT n hn t hl
    have high : k*b < t + (digits 2 n).sum := by
      by_contra! hlo
      have ht1 := (mem_Icc.mp (mem_filter.mp hl).1).1
      obtain ⟨a,ha,hnone⟩ := hg.2 t (mem_Icc.mpr ⟨ht1, by omega⟩)
      obtain ⟨p,hp,hp2,hbad⟩ := ho a ha
      exact (hnone p hp hp2).not_ge hbad
    refine mem_filter.mpr ⟨hl, ?_⟩
    intro a ha
    obtain ⟨p,hp,hp2,hbad⟩ := ho a ha
    refine ⟨p,hp,hp2,?_,hbad⟩
    by_contra! big
    have ex : ∃ i, b ≤ (digits 2 (a i)).sum := by
      by_contra! h
      have hh := digitsBudget ha.2.1 (ha.2.2 2 prime_two hg.1)
      have hu : (∑ i, (digits 2 (a i)).sum) ≤ k*b := by
        simpa using sum_le_sum (s := univ) (fun i _ => (h i).le)
      omega
    obtain ⟨i,hi⟩ := ex
    have hix : a i ≤ x := (ha.1 i).trans (mem_Icc.mp hn).2
    have hw : a i ∈ W := mem_filter.mpr ⟨mem_range.mpr (hix.trans_lt hxL),hi⟩
    have hia : T ≤ a i := le_of_not_gt fun lt => (E3.1 _ lt).not_ge hi
    have hpmod := Nat.mod_lt n hp.pos
    have hmod : a i % p ≤ ∑ j, a j % p :=
      single_le_sum (f := fun j => a j % p) (fun _ _ => Nat.zero_le _) (mem_univ i)
    apply hs
    exact mem_filter.mpr ⟨hn,a i,p,hw,hix,hp,big.1,by omega,by omega,by omega,
      (Nat.div_le_div_right (mem_Icc.mp hn).2).trans big.2.le⟩
  have total : (∑ n ∈ I, losses n) ≤ (∑ n ∈ I, (V n).card) + B.card*T + R*T :=
    (charge I B S T U V cardU sub).trans
      (Nat.add_le_add_left (Nat.mul_le_mul_right T hS) _)
  have realBound := mul_le_mul_of_nonneg_left
    (Nat.cast_le (α := ℝ) |>.mpr total) (Nat.cast_nonneg (α := ℝ) m)
  refine realBound.trans ?_
  have E := E3.2
  push_cast at E E1 E2 ⊢
  linarith only [E, E1, E2]

end OMA.R_Erdos400_erdos_400_parts_i_R1_H2_R1_H2_R1
