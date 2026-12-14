import OMAStatements.S_mo_327324

-- Reduction mo-327324.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ (n : ℕ), 0 < n → ∀ D : Set (Space n), D.Nonempty → IsOpen D → Bornology.IsBounded D → Convex ℝ D → Stric...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_327324_R1

open OMA.S_mo_327324

def H1 : Prop := (∀ (n : ℕ), 0 < n → ∀ D : Set (Space n), D.Nonempty → IsOpen D → Bornology.IsBounded D → Convex ℝ D → StrictConvex ℝ (closure D) → CanPeel D)

def H2 : Prop := (∃ (n : ℕ) (D : Set (Space n)), 0 < n ∧ D.Nonempty ∧ IsOpen D ∧ Bornology.IsBounded D ∧ Convex ℝ D ∧ ¬ CanPeel D)

theorem main : H1 → H2 → type_of% @OMA.S_mo_327324.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_327324_R1
