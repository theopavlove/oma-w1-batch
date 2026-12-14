import OMAStatements.S_mo_354270

-- Reduction mo-354270.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ (n a b : ℕ) (X : Complex a) (Y : Complex b), 1 ≤ n → IsClosedManifold X n → IsClosedManifold Y n → Skele...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_354270_R1

open OMA.S_mo_354270

def H1 : Prop := (∀ (n a b : ℕ) (X : Complex a) (Y : Complex b), 1 ≤ n → IsClosedManifold X n → IsClosedManifold Y n → SkeletonIso X Y (n / 2 + 1) → Iso X Y)

def H2 : Prop := (∀ n : ℕ, 3 ≤ n → ∃ (m : ℕ) (X Y : Complex m), PureComplex X n ∧ PureComplex Y n ∧ Nonempty (↥(realization X) ≃ₜ Sphere n) ∧ Nonempty (↥(realization Y) ≃ₜ Sphere n) ∧ SkeletonIso X Y ((n + 1) / 2 - 1) ∧ ¬ Iso X Y)

theorem main : H1 → H2 → type_of% @OMA.S_mo_354270.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_354270_R1
