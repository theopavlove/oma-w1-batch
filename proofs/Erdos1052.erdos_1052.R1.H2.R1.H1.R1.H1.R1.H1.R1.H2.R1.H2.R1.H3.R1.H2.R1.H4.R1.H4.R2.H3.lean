import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2

-- Hoisted literals (identical values, written once)
abbrev z0 : Nat := 957329954441330777289506711969
abbrev z1 : Nat := 4975304872015884192244033889
abbrev z2 : Nat := 1551683025454905306461456353
abbrev z3 : Nat := 28484406989713
abbrev z4 : Nat := 49284901
abbrev z5 : Nat := 95504749
abbrev z6 : Nat := 957329954441330777289506711968
abbrev z7 : Nat := 478664977220665388644753355984
abbrev z8 : Nat := 87029995858302797935409701088
abbrev z9 : Nat := 6097643021919304313945902624
abbrev za : Nat := 4975304872015884192244033888
abbrev zb : Nat := 2487652436007942096122016944
abbrev zc : Nat := 1630885782693919552452311264
abbrev zd : Nat := 1551683025454905306461456352
abbrev ze : Nat := 775841512727452653230728176
abbrev zf : Nat := 517227675151635102153818784
abbrev zg : Nat := 382715759385837245557233376
abbrev zh : Nat := 174790935629236950390634784
abbrev zi : Nat := 106952290743082424007318368
abbrev zj : Nat := 9196496990787216621523168
abbrev zk : Nat := 2581835316896681042365152
abbrev zl : Nat := 1397950230968216968880032
abbrev zm : Nat := 78380603617490287658336
abbrev zn : Nat := 22815278063438105334752
abbrev zo : Nat := 19424406563002546708768
abbrev zp : Nat := 273838964524592975136



-- Reduction Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1 of step Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3
-- Credit: @ReSparkOS
--
-- The step says: a = padicValNat 2 n is bounded for unitary perfect n whose only repeated odd prime
-- is 3, when a = 8k mod 16k for one of k = 541, 601, 587.
-- This reduction splits it into its classes, one hypothesis per k (a an odd multiple of 4328, 4808, 4696).
-- In the class of k, 2^(8k) + 1 divides 2^a + 1, and each class has its own obstruction, which uses
-- only prime factors of 2^(8k) + 1 (taken from factordb.com and re-verified), not the exponent of 3:
--   H(k = 541): forced primes P28 (prime factor of 2^4328 + 1); 19 <- P28 (prime factor of 2^4328 + 1); contradiction: 5 divides both P28 + 1 and 19 + 1.
--   H(k = 601): forced primes P28 (prime factor of 2^4808 + 1); 17863 <- P28 (prime factor of 2^4808 + 1); contradiction: 11 divides both P28 + 1 and 17863 + 1.
--   H(k = 587): forced primes 131489 (prime factor of 2^4696 + 1); P30 (prime factor of 2^4696 + 1); contradiction: 5 divides both 131489 + 1 and P30 + 1.

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1

/-- No unitary perfect number with 3 as its only repeated odd prime has a = 4328 mod 8656. -/
def H1 : Prop :=
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    padicValNat 2 n % 8656 = 4328 → padicValNat 2 n ≤ A

/-- No unitary perfect number with 3 as its only repeated odd prime has a = 4808 mod 9616. -/
def H2 : Prop :=
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    padicValNat 2 n % 9616 = 4808 → padicValNat 2 n ≤ A

/-- No unitary perfect number with 3 as its only repeated odd prime has a = 4696 mod 9392. -/
def H3 : Prop :=
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    padicValNat 2 n % 9392 = 4696 → padicValNat 2 n ≤ A

theorem main : H1 → H2 → H3 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2.H3 := by
  rintro ⟨A1, h1⟩ ⟨A2, h2⟩ ⟨A3, h3⟩
  refine ⟨A1 + A2 + A3, fun n x0 x1 ⟨k, hk, hc⟩ => ?_⟩
  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl
  · have := h1 n x0 x1 (by omega)
    omega
  · have := h2 n x0 x1 (by omega)
    omega
  · have := h3 n x0 x1 (by omega)
    omega

end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1

namespace Child1


-- Step Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1.H1: hypothesis H1 of reduction Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1
-- Credit: @ReSparkOS
-- The class is empty, so A = 0 works: a is an odd multiple of 4328, so 2^4328 + 1 divides 2^a + 1.
-- Forced simple primes of n: 4975304872015884192244033889 (prime factor of 2^4328 + 1); 19 <- 4975304872015884192244033889 (prime factor of 2^4328 + 1).
-- Contradiction: 5 divides both 4975304872015884192244033889 + 1 and 19 + 1, while every odd prime other than 3 occurs
-- exactly once on the left of the balance equation.

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one facts prime_dvd_prime_pow zmod_ne_one)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1 (two_pow_add_one_dvd_of_odd_mul)

namespace OMA.Helpers

theorem prime_28484406989713 : Nat.Prime z3 := by
  refine lucas_primality z3 (5 : ZMod z3) ?_ (fun q hq hd => ?_)
  · rw [show z3 - 1 = 28484406989712 from by norm_num]
    reduce_mod_char
  · have e : z3 - 1 = [2 ^ 4, 3 ^ 4, 17 ^ 1, 19 ^ 1, 109 ^ 1, 624271 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 2 = 14242203494856 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 14242203494856 = ((28484406989712 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 3 = 9494802329904 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 9494802329904 = ((24610248752800 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 17 = 1675553352336 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 1675553352336 = ((395905596017 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 19 = 1499179315248 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 1499179315248 = ((11493584904059 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 109 = 261324834768 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 261324834768 = ((15979054943709 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z3 - 1) / 624271 = 45628272 from by norm_num]
      have h2 : (5 : ZMod z3) ^ 45628272 = ((27147343386970 : ℕ) : ZMod z3) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

theorem prime_4975304872015884192244033889 : Nat.Prime z1 := by
  refine lucas_primality z1 (3 : ZMod z1) ?_ (fun q hq hd => ?_)
  · rw [show z1 - 1 = za from by norm_num]
    reduce_mod_char
  · have e : z1 - 1 = [2 ^ 5, 13 ^ 1, 541 ^ 1, 3559 ^ 1, 218069 ^ 1, z3 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / 2 = zb from by norm_num]
      have h2 : (3 : ZMod z1) ^ zb = ((za : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / 13 = zg from by norm_num]
      have h2 : (3 : ZMod z1) ^ zg = ((1824990656428976601435827219 : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / 541 = zj from by norm_num]
      have h2 : (3 : ZMod z1) ^ zj = ((3722463154562687081845373171 : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / 3559 = zl from by norm_num]
      have h2 : (3 : ZMod z1) ^ zl = ((1671166909578604634062807020 : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / 218069 = zn from by norm_num]
      have h2 : (3 : ZMod z1) ^ zn = ((1199136665057261577440668395 : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq prime_28484406989713).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z1 - 1) / z3 = 174667665498976 from by norm_num]
      have h2 : (3 : ZMod z1) ^ 174667665498976 = ((2026516292938837068083563835 : ℕ) : ZMod z1) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

/-- `a` is not an odd multiple of `4328` when a power of `3` is the only repeated odd prime power. -/
theorem k_d4328 {m e : ℕ} {P : Finset ℕ} (hP : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2 ^ m + 1) * (1 + 3 ^ e) * ∏ p ∈ P, (p + 1) = 2 ^ (m + 1) * 3 ^ e * ∏ p ∈ P, p)
    (hd : 2 ^ 4328 + 1 ∣ 2 ^ m + 1) : False := by
  have hK : ∀ c : ℕ, c.Prime → c ∣ 3 ^ e → c ∈ ({3} : Finset ℕ) :=
    prime_dvd_prime_pow (by norm_num)
  have hnz : ∀ {c : ℕ}, c ≠ 3 → c ∉ ({3} : Finset ℕ) := fun h h' => h (Finset.mem_singleton.mp h')
  obtain ⟨S1, S2, S3, S4, S5, S6, S7, S8⟩ := facts hP hK E
  rw [show (2 : ℕ) ^ 4328 = (2 ^ 200) ^ 21 * 2 ^ 128 by rw [← pow_mul, ← pow_add]] at hd
  have R : ∀ x : ℕ, x ∣ (2 ^ 200) ^ 21 * 2 ^ 128 + 1 → x ∣ 2 ^ m + 1 := fun x hx => hx.trans hd
  have g4975304872015884192244033889 : z1 ∈ P :=
    S2 z1 prime_4975304872015884192244033889 (by norm_num) (hnz (by norm_num)) (R z1 (by norm_num))
  have g19 : 19 ∈ P :=
    S1 19 (by norm_num) (by norm_num) (hnz (by norm_num)) z1 g4975304872015884192244033889 (by norm_num)
  exact absurd (S3 5 (by norm_num) (by norm_num) (hnz (by norm_num)) z1 g4975304872015884192244033889 19 g19 (by norm_num)
    (by norm_num)) (by norm_num)

end OMA.Helpers

theorem child1_solution :
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1.H1 := by
  refine ⟨0, fun n h hiff hcls => ?_⟩
  exfalso
  have hn0 : n ≠ 0 := h.2.ne'
  have hsimple : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬ 2 ≤ n.factorization r := fun he' =>
      hr3 ((hiff r).mp ⟨hrp, hr2, (hrp.pow_dvd_iff_le_factorization hn0).mpr he'⟩)
    omega
  have h3n : 3 ∣ n := (dvd_pow_self 3 (by norm_num : 2 ≠ 0)).trans ((hiff 3).mpr rfl).2.2
  have h3pf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_three, h3n, hn0⟩
  have ha : n.factorization 2 = padicValNat 2 n := Nat.factorization_def n Nat.prime_two
  obtain ⟨hP, E⟩ := kernel_balance_one h h3pf (by norm_num) hsimple
  have hD : n.factorization 2 % (2 * 4328) = 4328 := by
    rw [ha]
    exact hcls
  exact OMA.Helpers.k_d4328 hP E (two_pow_add_one_dvd_of_odd_mul (d := 4328) hD)

end Child1

namespace Child2


-- Step Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1.H2: hypothesis H2 of reduction Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1
-- Credit: @ReSparkOS
-- The class is empty, so A = 0 works: a is an odd multiple of 4808, so 2^4808 + 1 divides 2^a + 1.
-- Forced simple primes of n: 1551683025454905306461456353 (prime factor of 2^4808 + 1); 17863 <- 1551683025454905306461456353 (prime factor of 2^4808 + 1).
-- Contradiction: 11 divides both 1551683025454905306461456353 + 1 and 17863 + 1, while every odd prime other than 3 occurs
-- exactly once on the left of the balance equation.

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one facts prime_dvd_prime_pow zmod_ne_one)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1 (two_pow_add_one_dvd_of_odd_mul)

namespace OMA.Helpers

theorem prime_95504749 : Nat.Prime z5 := by
  refine lucas_primality z5 (11 : ZMod z5) ?_ (fun q hq hd => ?_)
  · rw [show z5 - 1 = 95504748 from by norm_num]
    reduce_mod_char
  · have e : z5 - 1 = [2 ^ 2, 3 ^ 1, 67 ^ 1, 118787 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z5 - 1) / 2 = 47752374 from by norm_num]
      have h2 : (11 : ZMod z5) ^ 47752374 = ((95504748 : ℕ) : ZMod z5) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z5 - 1) / 3 = 31834916 from by norm_num]
      have h2 : (11 : ZMod z5) ^ 31834916 = ((25713811 : ℕ) : ZMod z5) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z5 - 1) / 67 = 1425444 from by norm_num]
      have h2 : (11 : ZMod z5) ^ 1425444 = ((9198111 : ℕ) : ZMod z5) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z5 - 1) / 118787 = 804 from by norm_num]
      have h2 : (11 : ZMod z5) ^ 804 = ((30940470 : ℕ) : ZMod z5) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

theorem prime_1551683025454905306461456353 : Nat.Prime z2 := by
  refine lucas_primality z2 (5 : ZMod z2) ?_ (fun q hq hd => ?_)
  · rw [show z2 - 1 = zd from by norm_num]
    reduce_mod_char
  · have e : z2 - 1 = [2 ^ 5, 3 ^ 2, 601 ^ 1, 5666407 ^ 1, 16565453 ^ 1, z5 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / 2 = ze from by norm_num]
      have h2 : (5 : ZMod z2) ^ ze = ((zd : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / 3 = zf from by norm_num]
      have h2 : (5 : ZMod z2) ^ zf = ((255577936738767579766365140 : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / 601 = zk from by norm_num]
      have h2 : (5 : ZMod z2) ^ zk = ((897478901755172757816776250 : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / 5666407 = zp from by norm_num]
      have h2 : (5 : ZMod z2) ^ zp = ((1080498223078146165257260635 : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / 16565453 = 93669821492651321184 from by norm_num]
      have h2 : (5 : ZMod z2) ^ 93669821492651321184 = ((236318899121330349641853220 : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq prime_95504749).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z2 - 1) / z5 = 16247181859562871648 from by norm_num]
      have h2 : (5 : ZMod z2) ^ 16247181859562871648 = ((60855291334453171427380185 : ℕ) : ZMod z2) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

/-- `a` is not an odd multiple of `4808` when a power of `3` is the only repeated odd prime power. -/
theorem k_d4808 {m e : ℕ} {P : Finset ℕ} (hP : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2 ^ m + 1) * (1 + 3 ^ e) * ∏ p ∈ P, (p + 1) = 2 ^ (m + 1) * 3 ^ e * ∏ p ∈ P, p)
    (hd : 2 ^ 4808 + 1 ∣ 2 ^ m + 1) : False := by
  have hK : ∀ c : ℕ, c.Prime → c ∣ 3 ^ e → c ∈ ({3} : Finset ℕ) :=
    prime_dvd_prime_pow (by norm_num)
  have hnz : ∀ {c : ℕ}, c ≠ 3 → c ∉ ({3} : Finset ℕ) := fun h h' => h (Finset.mem_singleton.mp h')
  obtain ⟨S1, S2, S3, S4, S5, S6, S7, S8⟩ := facts hP hK E
  rw [show (2 : ℕ) ^ 4808 = (2 ^ 200) ^ 24 * 2 ^ 8 by rw [← pow_mul, ← pow_add]] at hd
  have R : ∀ x : ℕ, x ∣ (2 ^ 200) ^ 24 * 2 ^ 8 + 1 → x ∣ 2 ^ m + 1 := fun x hx => hx.trans hd
  have g1551683025454905306461456353 : z2 ∈ P :=
    S2 z2 prime_1551683025454905306461456353 (by norm_num) (hnz (by norm_num)) (R z2 (by norm_num))
  have g17863 : 17863 ∈ P :=
    S1 17863 (by norm_num) (by norm_num) (hnz (by norm_num)) z2 g1551683025454905306461456353 (by norm_num)
  exact absurd (S3 11 (by norm_num) (by norm_num) (hnz (by norm_num)) z2 g1551683025454905306461456353 17863 g17863 (by norm_num)
    (by norm_num)) (by norm_num)

end OMA.Helpers

theorem child2_solution :
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1.H2 := by
  refine ⟨0, fun n h hiff hcls => ?_⟩
  exfalso
  have hn0 : n ≠ 0 := h.2.ne'
  have hsimple : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬ 2 ≤ n.factorization r := fun he' =>
      hr3 ((hiff r).mp ⟨hrp, hr2, (hrp.pow_dvd_iff_le_factorization hn0).mpr he'⟩)
    omega
  have h3n : 3 ∣ n := (dvd_pow_self 3 (by norm_num : 2 ≠ 0)).trans ((hiff 3).mpr rfl).2.2
  have h3pf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_three, h3n, hn0⟩
  have ha : n.factorization 2 = padicValNat 2 n := Nat.factorization_def n Nat.prime_two
  obtain ⟨hP, E⟩ := kernel_balance_one h h3pf (by norm_num) hsimple
  have hD : n.factorization 2 % (2 * 4808) = 4808 := by
    rw [ha]
    exact hcls
  exact OMA.Helpers.k_d4808 hP E (two_pow_add_one_dvd_of_odd_mul (d := 4808) hD)

end Child2

namespace Child3


-- Step Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1.H3: hypothesis H3 of reduction Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2.R1.H4.R1.H4.R2.H3.R1
-- Credit: @ReSparkOS
-- The class is empty, so A = 0 works: a is an odd multiple of 4696, so 2^4696 + 1 divides 2^a + 1.
-- Forced simple primes of n: 131489 (prime factor of 2^4696 + 1); 957329954441330777289506711969 (prime factor of 2^4696 + 1).
-- Contradiction: 5 divides both 131489 + 1 and 957329954441330777289506711969 + 1, while every odd prime other than 3 occurs
-- exactly once on the left of the balance equation.

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one facts prime_dvd_prime_pow zmod_ne_one)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1 (two_pow_add_one_dvd_of_odd_mul)

namespace OMA.Helpers

theorem prime_49284901 : Nat.Prime z4 := by
  refine lucas_primality z4 (2 : ZMod z4) ?_ (fun q hq hd => ?_)
  · rw [show z4 - 1 = 49284900 from by norm_num]
    reduce_mod_char
  · have e : z4 - 1 = [2 ^ 2, 3 ^ 2, 5 ^ 2, 7 ^ 1, 7823 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z4 - 1) / 2 = 24642450 from by norm_num]
      have h2 : (2 : ZMod z4) ^ 24642450 = ((49284900 : ℕ) : ZMod z4) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z4 - 1) / 3 = 16428300 from by norm_num]
      have h2 : (2 : ZMod z4) ^ 16428300 = ((6274073 : ℕ) : ZMod z4) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z4 - 1) / 5 = 9856980 from by norm_num]
      have h2 : (2 : ZMod z4) ^ 9856980 = ((39925233 : ℕ) : ZMod z4) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z4 - 1) / 7 = 7040700 from by norm_num]
      have h2 : (2 : ZMod z4) ^ 7040700 = ((23264505 : ℕ) : ZMod z4) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z4 - 1) / 7823 = 6300 from by norm_num]
      have h2 : (2 : ZMod z4) ^ 6300 = ((22925172 : ℕ) : ZMod z4) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

theorem prime_957329954441330777289506711969 : Nat.Prime z0 := by
  refine lucas_primality z0 (3 : ZMod z0) ?_ (fun q hq hd => ?_)
  · rw [show z0 - 1 = z6 from by norm_num]
    reduce_mod_char
  · have e : z0 - 1 = [2 ^ 5, 11 ^ 1, 157 ^ 1, 587 ^ 1, 5477 ^ 1, 8951 ^ 1, 12213863 ^ 1, z4 ^ 1].prod := by norm_num
    rw [e] at hd
    obtain ⟨x, hx, hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 2 = z7 from by norm_num]
      have h2 : (3 : ZMod z0) ^ z7 = ((z6 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 11 = z8 from by norm_num]
      have h2 : (3 : ZMod z0) ^ z8 = ((620738956414447140167369343778 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 157 = z9 from by norm_num]
      have h2 : (3 : ZMod z0) ^ z9 = ((424256539083151371378015742712 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 587 = zc from by norm_num]
      have h2 : (3 : ZMod z0) ^ zc = ((612751448876099964432786532514 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 5477 = zh from by norm_num]
      have h2 : (3 : ZMod z0) ^ zh = ((155057063912382026278569930406 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 8951 = zi from by norm_num]
      have h2 : (3 : ZMod z0) ^ zi = ((306026896641843238051667536573 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / 12213863 = zm from by norm_num]
      have h2 : (3 : ZMod z0) ^ zm = ((440942441341079369357113330129 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hq prime_49284901).mp (hq.dvd_of_dvd_pow hqx)
      subst h1
      rw [show (z0 - 1) / z4 = zo from by norm_num]
      have h2 : (3 : ZMod z0) ^ zo = ((713045645690355599150577193822 : ℕ) : ZMod z0) := by
        push_cast
        reduce_mod_char
      rw [h2]
      exact zmod_ne_one (by norm_num)

/-- `a` is not an odd multiple of `4696` when a power of `3` is the only repeated odd prime power. -/
theorem k_d4696 {m e : ℕ} {P : Finset ℕ} (hP : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (E : (2 ^ m + 1) * (1 + 3 ^ e) * ∏ p ∈ P, (p + 1) = 2 ^ (m + 1) * 3 ^ e * ∏ p ∈ P, p)
    (hd : 2 ^ 4696 + 1 ∣ 2 ^ m + 1) : False := by
  have hK : ∀ c : ℕ, c.Prime → c ∣ 3 ^ e → c ∈ ({3} : Finset ℕ) :=
    prime_dvd_prime_pow (by norm_num)
  have hnz : ∀ {c : ℕ}, c ≠ 3 → c ∉ ({3} : Finset ℕ) := fun h h' => h (Finset.mem_singleton.mp h')
  obtain ⟨S1, S2, S3, S4, S5, S6, S7, S8⟩ := facts hP hK E
  rw [show (2 : ℕ) ^ 4696 = (2 ^ 200) ^ 23 * 2 ^ 96 by rw [← pow_mul, ← pow_add]] at hd
  have R : ∀ x : ℕ, x ∣ (2 ^ 200) ^ 23 * 2 ^ 96 + 1 → x ∣ 2 ^ m + 1 := fun x hx => hx.trans hd
  have g131489 : 131489 ∈ P :=
    S2 131489 (by norm_num) (by norm_num) (hnz (by norm_num)) (R 131489 (by norm_num))
  have g957329954441330777289506711969 : z0 ∈ P :=
    S2 z0 prime_957329954441330777289506711969 (by norm_num) (hnz (by norm_num)) (R z0 (by norm_num))
  exact absurd (S3 5 (by norm_num) (by norm_num) (hnz (by norm_num)) 131489 g131489 z0 g957329954441330777289506711969 (by norm_num)
    (by norm_num)) (by norm_num)

end OMA.Helpers

theorem child3_solution :
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1.H3 := by
  refine ⟨0, fun n h hiff hcls => ?_⟩
  exfalso
  have hn0 : n ≠ 0 := h.2.ne'
  have hsimple : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬ 2 ≤ n.factorization r := fun he' =>
      hr3 ((hiff r).mp ⟨hrp, hr2, (hrp.pow_dvd_iff_le_factorization hn0).mpr he'⟩)
    omega
  have h3n : 3 ∣ n := (dvd_pow_self 3 (by norm_num : 2 ≠ 0)).trans ((hiff 3).mpr rfl).2.2
  have h3pf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_three, h3n, hn0⟩
  have ha : n.factorization 2 = padicValNat 2 n := Nat.factorization_def n Nat.prime_two
  obtain ⟨hP, E⟩ := kernel_balance_one h h3pf (by norm_num) hsimple
  have hD : n.factorization 2 % (2 * 4696) = 4696 := by
    rw [ha]
    exact hcls
  exact OMA.Helpers.k_d4696 hP E (two_pow_add_one_dvd_of_odd_mul (d := 4696) hD)

end Child3


theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2.H3 :=
  OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H1_R1_H2_R1_H2_R1_H3_R1_H2_R1_H4_R1_H4_R2_H3_R1.main
    Child1.child1_solution Child2.child2_solution Child3.child3_solution
