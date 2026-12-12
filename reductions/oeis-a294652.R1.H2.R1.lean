import OMAReductions.R_oeis_a294652_R1

-- Reduction oeis-a294652.R1.H2.R1 of step oeis-a294652.R1.H2
-- Credit: @theopavlove

namespace OMA.R_oeis_a294652_R1_H2_R1

open OMA.S_oeis_a294652

-- Write 4^k = 2^m * x with m = floor(k/3). Dividing x by 5^m
-- separates the two blocks without any decimal carries.
-- The residue estimate fails at 480, the quotient estimate at the
-- other seven listed exponents; these are checked below, not assumed.
def H1 : Prop :=
  ∀ k : ℕ, 460 < k → k ≠ 480 →
    let m := k / 3
    digsum (2^m * (2^(2*k-m) % 5^m)) ≤ 5*m

def H2 : Prop :=
  ∀ k : ℕ, 460 < k → k ∉ [587, 601, 619, 683, 810, 1032, 1188] →
    let m := k / 3
    digsum (2^(2*k-m) / 5^m) + 5*m ≤ 3*k

lemma blocks (m a b : ℕ) (ha : a < 10^m) :
    digsum (a + 10^m * b) = digsum a + digsum b := by
  by_cases hb : b = 0
  · simp [hb, digsum]
  have hlen : (Nat.digits 10 a).length ≤ m := by
    by_cases h : a = 0
    · simp [h]
    by_contra! hl
    have hpow : 10^(m+1) ≤ 10^(Nat.digits 10 a).length :=
      Nat.pow_le_pow_right (by decide) hl
    rw [pow_succ'] at hpow
    have := hpow.trans (Nat.base_pow_length_digits_le 10 a (by decide) h)
    omega
  have hd := Nat.digits_append_zeroes_append_digits
    (b := 10) (n := a) (k := m - (Nat.digits 10 a).length) (by decide) (Nat.pos_of_ne_zero hb)
  rw [Nat.add_sub_of_le hlen] at hd
  unfold digsum
  rw [← hd]
  simp

lemma step (n : ℕ) : digsum n = n % 10 + digsum (n / 10) := by
  by_cases h : n = 0
  · simp [h]
  unfold digsum
  rw [Nat.digits_def' (by decide : 1 < 10) (Nat.pos_of_ne_zero h), List.sum_cons]

lemma pred (k : ℕ) : digsum (4^k - 1) + 1 = digsum (4^k) := by
  have h : 4^k % 10 ≠ 0 := by
    intro e
    have hd : 5 ∣ 4^k := dvd_trans (by decide : 5 ∣ 10) (Nat.dvd_of_mod_eq_zero e)
    exact (by decide : ¬ 5 ∣ 4) ((by decide : Nat.Prime 5).dvd_of_dvd_pow hd)
  generalize 4^k = n at h ⊢
  have hn : 0 < n := by omega
  rw [step (n - 1), step n, show (n - 1) / 10 = n / 10 by omega]
  omega

-- A bounded decimal fold for checking exceptional exponents in the kernel.
lemma fold_sum (f n : ℕ) (hn : n < 10^f) :
    Nat.rec (motive := fun _ => ℕ → ℕ) (fun _ => 0)
      (fun _ r x => x % 10 + r (x / 10)) f n = digsum n := by
  induction f generalizing n with
  | zero =>
    have : n = 0 := by simpa using hn
    subst n
    simp [digsum]
  | succ f ih =>
    have h : n / 10 < 10 ^ f := by
      rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 10)]
      simpa [pow_succ] using hn
    rw [step n]
    exact congrArg (n % 10 + ·) (ih _ h)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
lemma exceptions (k : ℕ) (hk : k ∈ [480, 587, 601, 619, 683, 810, 1032, 1188]) :
    digsum (4^k) ≤ 3*k := by
  have test : ∀ t ∈ [480, 587, 601, 619, 683, 810, 1032, 1188],
      4^t < (10:ℕ)^720 ∧
      Nat.rec (motive := fun _ => ℕ → ℕ) (fun _ => 0)
        (fun _ r x => x % 10 + r (x / 10)) 720 (4^t) ≤ 3*t := by
    decide +kernel
  rw [← fold_sum 720 _ (test k hk).1]
  exact (test k hk).2

theorem main : H1 → H2 → OMA.R_oeis_a294652_R1.H2 := by
  intro lo hi k hk
  have hp := pred k
  suffices digsum (4^k) ≤ 3*k by omega
  by_cases h : k ∈ [480, 587, 601, 619, 683, 810, 1032, 1188]
  · exact exceptions k h
  rw [List.mem_cons, not_or] at h
  let m := k / 3
  let x := 2^(2*k-m)
  have hl : digsum (2^m * (x % 5^m)) ≤ 5*m := lo k hk h.1
  have hu : digsum (x / 5^m) + 5*m ≤ 3*k := hi k hk h.2
  have ten : 10^m = 2^m * 5^m := by rw [← mul_pow, show (2:ℕ) * 5 = 10 by decide]
  have small : 2^m * (x % 5^m) < 10^m := by
    rw [ten]
    exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ (by positivity)) (by positivity)
  have decomp : 4^k = 2^m * (x % 5^m) + 10^m * (x / 5^m) := by
    rw [ten, mul_assoc, ← mul_add, Nat.mod_add_div]
    unfold x
    rw [← pow_add, Nat.add_sub_of_le (show m ≤ 2*k by unfold m; omega), pow_mul]
    <;> rfl
  rw [decomp, blocks _ _ _ small]
  omega

end OMA.R_oeis_a294652_R1_H2_R1
