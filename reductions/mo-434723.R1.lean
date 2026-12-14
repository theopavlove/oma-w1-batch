import OMAStatements.S_mo_434723

-- Reduction mo-434723.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ (M : KripkeModel) (w : M.W) (φ : Form), (eval M w (dia φ) ↔ ∃ v, M.R w v ∧ eval M v φ) ∧ (eval M w (cdia...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_434723_R1

open OMA.S_mo_434723

def H1 : Prop := (∀ (M : KripkeModel) (w : M.W) (φ : Form), (eval M w (dia φ) ↔ ∃ v, M.R w v ∧ eval M v φ) ∧ (eval M w (cdia φ) ↔ ∃ v, ¬ M.R w v ∧ eval M v φ))

def H2 : Prop := (∀ (M : KripkeModel) (w : M.W) (φ : Form), (eval M w (univ φ) ↔ ∀ v, eval M v φ) ∧ (eval M w (exis φ) ↔ ∃ v, eval M v φ)) ∧ (∀ (Γ : Form → Prop) (φ : Form), Derives Γ φ ↔ SemConseq Γ φ) ∧ (∀ (φ : Form), Provable φ ↔ Valid φ)

theorem main : H1 → H2 → type_of% @OMA.S_mo_434723.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_434723_R1
