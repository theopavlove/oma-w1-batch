import OMAReductions.R_opg_maceachen_conjecture_R2

open Nat

theorem OMA.solution : OMA.R_opg_maceachen_conjecture_R2.H1 := by
  intro p m q hp hq hm hd hs
  apply or_iff_not_imp_left.mpr
  intro h
  by_contra hn
  have e := minFac_prime h
  refine hs _ e ?_ (minFac_sq_le_self hd hn) (minFac_dvd _)
  by_contra! u
  have f := (e.dvd_primorial_iff.mpr u).trans hm
  apply (prime_def_lt'.mp hp).2 _ e.two_le (lt_of_le_of_lt u hq)
  rcases le_total p m with l | l
  · apply (dvd_sub_iff_right l f).mp
    rw [← dist_eq_sub_of_le l]
    exact minFac_dvd _
  · apply (dvd_sub_iff_left l f).mp
    rw [← dist_eq_sub_of_le_right l]
    exact minFac_dvd _
