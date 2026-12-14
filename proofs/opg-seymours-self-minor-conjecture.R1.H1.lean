import OMAReductions.R_opg_seymours_self_minor_conjecture_R1
import Mathlib

open OMA.S_opg_seymours_self_minor_conjecture

theorem OMA.solution : OMA.R_opg_seymours_self_minor_conjecture_R1.H1 := by
  intro V _ _ G ⟨C, hconn, hdisj, hadj⟩
  obtain ⟨ι, hι⟩ := Countable.exists_injective_nat V
  refine ⟨fun v => C (ι v + 1), ⟨fun v => (hconn _).1, ?_, ?_⟩, ?_⟩
  · intro u v huv
    apply hdisj
    exact fun h => huv (hι (by omega))
  · intro u v huv
    exact hadj _ _ fun h => G.ne_of_adj huv (hι (by omega))
  · left
    obtain ⟨w, hw⟩ := (hconn 0).2
    exact ⟨w, fun v hv => Set.disjoint_left.mp (hdisj (by omega)) hw hv⟩
