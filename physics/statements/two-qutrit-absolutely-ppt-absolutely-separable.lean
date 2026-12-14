import Mathlib

/-!
Formal statement of the physics problem two-qutrit-absolutely-ppt-absolutely-separable:
Are absolutely PPT two-qutrit states absolutely separable?
https://lefttosolve.com/physics/p/two-qutrit-absolutely-ppt-absolutely-separable
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Reading of the source. A state on `ℂ³ ⊗ ℂ³` is a density matrix, identified here with a complex
`Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3)` indexed by the pair `(i, j)` of local indices, so that no
reindexing from `Fin 9` is needed anywhere: a unitary on `ℂ⁹` is a unitary matrix on that same
index type. `absolutely PPT` is characterised by Hildebrand (2007) through the two 3 × 3 real
matrices below being positive semidefinite; `positive semidefinite` is written as the quadratic form
being nonnegative on all of `ℝ³`, which is equivalent for these symmetric matrices and needs no
matrix library. The question is stated in its affirmative form: for every such spectrum and every
unitary, `U * diag(λ) * U†` is separable. Its negation is exactly the counterexample of the second
form of the question, "a spectrum satisfying the two conditions and a unitary `U` such that
`U diag(λ) U†` is entangled", with `entangled` the negation of `separable` below.

Conventions and the reading of each hypothesis, so a reviewer can check faithfulness line by line:
* the spectrum is `λ : Fin 9 → ℝ`, with `λ 0` the largest eigenvalue, i.e. `λ i` is `λ_{i+1}` in the
  source; `hmono` is `λ_1 ≥ λ_2 ≥ … ≥ λ_9`, `hpos` is `λ_9 ≥ 0`, `hsum` is `∑ λ = 1`;
* `absolutelyPPTConditions λ` is Hildebrand's pair of conditions, entry for entry;
* the state of that spectrum is `state λ`, the diagonal matrix of `λ` in the fixed order `idx`;
* `separable ρ` is the definition of separability of a mixed state: `ρ` is a finite convex
  combination of rank-one projectors onto unit product vectors;
* `hU` says that `U` is unitary, `U† * U = 1`.
-/

open scoped BigOperators

namespace OMA.Physics.two_qutrit_absolutely_ppt_absolutely_separable

/-- The position of the local pair `(i, j)` in the fixed ordering of the nine basis vectors of
`ℂ³ ⊗ ℂ³`, used only to read the spectrum off the diagonal. -/
def idx (p : Fin 3 × Fin 3) : Fin 9 :=
  ⟨p.1.val * 3 + p.2.val, by omega⟩

/-- The rank-one projector onto the product vector `a ⊗ b`, as a matrix on `Fin 3 × Fin 3`. -/
def pureProduct (a b : Fin 3 → ℂ) : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  fun r s => a r.1 * b r.2 * star (a s.1 * b s.2)

/-- `ρ` is separable: a finite convex combination of rank-one projectors onto unit product
vectors. `n` ranges over the natural numbers, so every finite convex combination is covered; `n = 0`
gives an empty sum, which cannot have total weight one, so there is no vacuous case. -/
def separable (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (a b : Fin n → Fin 3 → ℂ),
    (∀ m, 0 ≤ p m) ∧
      (∑ m, p m = 1) ∧
      (∀ m, (∑ i, Complex.normSq (a m i)) = 1) ∧
      (∀ m, (∑ i, Complex.normSq (b m i)) = 1) ∧
      ρ = ∑ m, (p m : ℂ) • pureProduct (a m) (b m)

/-- The state with spectrum `λ`: the diagonal matrix in the fixed order `idx`, so that its
eigenvalues are the `λ i`. -/
noncomputable def state (λ : Fin 9 → ℝ) : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  Matrix.diagonal (fun p => (λ (idx p) : ℂ))

/-- Hildebrand's first 3 × 3 matrix, for the spectrum `λ` read as `λ_1, …, λ_9`. -/
def hilbOne (λ : Fin 9 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![2 * λ 8, λ 7 - λ 0, λ 5 - λ 1;
     λ 7 - λ 0, 2 * λ 6, λ 4 - λ 2;
     λ 5 - λ 1, λ 4 - λ 2, 2 * λ 3]

/-- Hildebrand's second 3 × 3 matrix, for the spectrum `λ` read as `λ_1, …, λ_9`. -/
def hilbTwo (λ : Fin 9 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![2 * λ 8, λ 7 - λ 0, λ 6 - λ 1;
     λ 7 - λ 0, 2 * λ 5, λ 4 - λ 2;
     λ 6 - λ 1, λ 4 - λ 2, 2 * λ 3]

/-- The two matrices are positive semidefinite: their quadratic forms are nonnegative on `ℝ³`. -/
def absolutelyPPTConditions (λ : Fin 9 → ℝ) : Prop :=
  (∀ x : Fin 3 → ℝ, 0 ≤ ∑ i, ∑ j, x i * hilbOne λ i j * x j) ∧
    (∀ x : Fin 3 → ℝ, 0 ≤ ∑ i, ∑ j, x i * hilbTwo λ i j * x j)

/-- The question, affirmative form: every state on `ℂ³ ⊗ ℂ³` whose spectrum satisfies
Hildebrand's two conditions is absolutely separable, i.e. `U * diag(λ) * U†` is separable for every
unitary `U` on `ℂ⁹`. A disproof of this is the counterexample the second form of the question asks
for. -/
theorem main (λ : Fin 9 → ℝ)
    (hpos : ∀ i, 0 ≤ λ i)
    (hmono : ∀ i j : Fin 9, i ≤ j → λ j ≤ λ i)
    (hsum : ∑ i, λ i = 1)
    (hPPT : absolutelyPPTConditions λ)
    (U : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ)
    (hU : Matrix.conjTranspose U * U = 1) :
    separable (U * state λ * Matrix.conjTranspose U) := by
  sorry

end OMA.Physics.two_qutrit_absolutely_ppt_absolutely_separable
