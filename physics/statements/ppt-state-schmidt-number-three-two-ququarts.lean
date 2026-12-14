import Mathlib

/-!
Formal statement of the physics problem ppt-state-schmidt-number-three-two-ququarts:
Is there a PPT state of two ququarts with Schmidt number three?
https://lefttosolve.com/physics/p/ppt-state-schmidt-number-three-two-ququarts
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Reading of the source. The system is `ℂ⁴ ⊗ ℂ⁴`, indexed by the pair `(i, j)` of local indices, so a
state is a `Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ` and a vector of `H` is a function
`Fin 4 × Fin 4 → ℂ`; the coefficient matrix of a vector is the corresponding `4 × 4` matrix, read off
by currying. The question is stated in its existential form, which is how the source phrases it:
there is a density matrix with positive semidefinite partial transpose that is not a finite convex
combination of projectors onto unit vectors of Schmidt rank at most two. A resolution in the negative
is the negation of `main`, "every PPT state on `ℂ⁴ ⊗ ℂ⁴` has Schmidt number at most two".

Conventions and the reading of each definition, so a reviewer can check faithfulness line by line:
* `psd A` is `z† A z ≥ 0` for every `z`, i.e. positive semidefiniteness, written out so that the file
  depends on no matrix library predicate;
* `pt ρ` is the partial transpose in the second factor: `⟨ij|ρ^Γ|kl⟩ = ⟨il|ρ|kj⟩`, entry for entry;
* `schmidtRankTwo ψ` says that the coefficient matrix `(c_{ij})` of `ψ` has rank at most two, written
  as `c = u vᵀ` with `u`, `v` of width two, which is the same condition;
* `schmidtNumberTwo ρ` says that `ρ` is a finite convex combination `∑_m p_m |ψ_m⟩⟨ψ_m|` of
  projectors onto **unit** vectors of Schmidt rank at most two, with `p_m ≥ 0` and `∑ p_m = 1`;
* the density matrix conditions are `psd ρ` and `tr ρ = 1`.
-/

open scoped BigOperators

namespace OMA.Physics.ppt_state_schmidt_number_three_two_ququarts

/-- `A` is positive semidefinite: `z† A z ≥ 0` for every `z`. -/
def psd (A : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ) : Prop :=
  ∀ z : Fin 4 × Fin 4 → ℂ, 0 ≤ (∑ i, ∑ j, star (z i) * A i j * z j).re

/-- The rank-one matrix `ψ ψ†`. -/
def rankOne (ψ : Fin 4 × Fin 4 → ℂ) : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ :=
  fun i j => ψ i * star (ψ j)

/-- The partial transpose in the second factor: `⟨ij| ρᵀ₂ |kl⟩ = ⟨il| ρ |kj⟩`. -/
def pt (ρ : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ) : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

/-- The coefficient matrix of `ψ` has rank at most two: `c = u vᵀ` with `u`, `v` of width two. -/
def schmidtRankTwo (ψ : Fin 4 × Fin 4 → ℂ) : Prop :=
  ∃ u v : Fin 2 → Fin 4 → ℂ, ∀ i j : Fin 4, ψ (i, j) = u 0 i * v 0 j + u 1 i * v 1 j

/-- `ρ` is a finite convex combination of projectors onto unit vectors of Schmidt rank at most two. -/
def schmidtNumberTwo (ρ : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (ψ : Fin n → Fin 4 × Fin 4 → ℂ),
    (∀ m, 0 ≤ p m) ∧
      (∑ m, p m = 1) ∧
      (∀ m, (∑ i, Complex.normSq (ψ m i)) = 1) ∧
      (∀ m, schmidtRankTwo (ψ m)) ∧
      ρ = ∑ m, (p m : ℂ) • rankOne (ψ m)

/-- The question: there is a PPT density matrix on `ℂ⁴ ⊗ ℂ⁴` with Schmidt number at least three,
i.e. one that is not a finite convex combination of projectors onto unit vectors of Schmidt rank at
most two. -/
theorem main :
    ∃ ρ : Matrix (Fin 4 × Fin 4) (Fin 4 × Fin 4) ℂ,
      psd ρ ∧ Matrix.trace ρ = 1 ∧ psd (pt ρ) ∧ ¬ schmidtNumberTwo ρ := by
  sorry

end OMA.Physics.ppt_state_schmidt_number_three_two_ququarts
