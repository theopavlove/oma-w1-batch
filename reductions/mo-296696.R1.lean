import OMAStatements.S_mo_296696

-- Reduction mo-296696.R1. Credit: @theopavlove
-- The target is a conjunction: (∃ α : ℝ, Filter.Tendsto (convergent (fun n => Nat.factorial (n + 1))) Filter.atTop (nhds α) ∧ Transcendent...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_296696_R1

open OMA.S_mo_296696

def H1 : Prop := (∃ α : ℝ, Filter.Tendsto (convergent (fun n => Nat.factorial (n + 1))) Filter.atTop (nhds α) ∧ Transcendental ℚ α)

def H2 : Prop := ∃ α : ℝ, Filter.Tendsto (convergent (fun n => 2 ^ n)) Filter.atTop (nhds α) ∧ Transcendental ℚ α

theorem main : H1 → H2 → type_of% @OMA.S_mo_296696.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_296696_R1
