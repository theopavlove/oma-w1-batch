import OMAReductions.R_oeis_a354499_R1_H1_R1
import Mathlib

/-!
# oeis-a354499.R1.H1.R1.H1: a(n) ≤ 18 for 400 < n ≤ 2000, by one finite check

The 1600 cases of the interval are discharged at once: for every n in (400, 2000] a
witness `k < 19` and a proper divisor `d < 62` of `(2 k + 1) ^ 2 + 2 n` are found by
kernel evaluation, and `bound_of_witness` bounds `a n` by `k`.
-/

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_oeis_a354499_R1_H1_R1.H1 := by
  intro n h400 h2000
  have key : ∀ n ∈ Finset.Icc 401 2000,
      ∃ k ∈ Finset.range 19, ∃ d ∈ Finset.range 62,
        2 ≤ d ∧ d < (2 * k + 1) ^ 2 + 2 * n ∧ d ∣ (2 * k + 1) ^ 2 + 2 * n := by
    decide
  obtain ⟨k, hk, d, hd, hd2, hlt, hdiv⟩ := key n (by rw [Finset.mem_Icc]; omega)
  rw [Finset.mem_range] at hk hd
  exact OMA.R_oeis_a354499_R1_H1_R1.bound_of_witness (n := n) (k := k) (by omega)
    (OMA.R_oeis_a354499_R1_H1_R1.not_prime_of_dvd (m := (2 * k + 1) ^ 2 + 2 * n) (d := d) hd2 hlt hdiv)
