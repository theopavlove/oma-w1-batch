import Mathlib

/-!
Formal statement of the physics problem flagged-hesse-ququart-projective-simulability:
how small can the projective-simulability visibility threshold of a ququart POVM be?
https://lefttosolve.com/physics/p/flagged-hesse-ququart-projective-simulability
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Reading of the source. Everything lives on `ℂ⁴`, so a matrix is a `Matrix (Fin 4) (Fin 4) ℂ` and a
POVM is a family of such matrices indexed by its outcome set. The ten outcomes of the flagged Hesse
POVM are indexed by `Option (Fin 3 × Fin 3)`: `some (r, k)` is the Hesse effect `z_{r,k} z_{r,k}† / 6`
and `none` is the tenth effect `e_3 e_3†`. The question is stated as the implication the source asks
for: for every visibility `v ∈ [0, 1]`, if the depolarised flagged Hesse POVM is projective-simulable
then so is the depolarisation of every finite-outcome ququart POVM `E` at the same visibility. Its
negation is exactly a `v` and an `E` for which the implication fails, which is the second form of the
question.

Conventions and the reading of each definition, so a reviewer can check faithfulness line by line:
* `ω = (-1 + i√3)/2`, `z_{r,k} = e_{(r+1) mod 3} - ω^k e_{(r+2) mod 3}` with `e_j` the `j`-th vector of
  the standard basis of `ℂ⁴`, exactly as in the source; the index arithmetic on `r`, `k` is that of
  `Fin 3`, so it is already modulo three.
* `psd A` is `z† A z ≥ 0` for every `z : Fin 4 → ℂ`, i.e. positive semidefiniteness, written out to
  avoid depending on a matrix library predicate.
* `isPOVM E` is: every effect is positive semidefinite and the effects sum to the identity.
* `depol v E` is `D_v`: `v • E_a + (1 - v) * (Tr E_a) / 4 • I`, the trace taken as a real number.
* `projectiveSimulable E` is the source's definition: a finite list `L` of projective measurements
  `(P_{j,a})_a` (Hermitian, idempotent, pairwise orthogonal for distinct outcomes, summing to the
  identity) and weights `p_j ≥ 0` summing to one, with `E_a = ∑_j p_j P_{j,a}` for every outcome `a`.
  Zero projectors are allowed, as the source says, and nothing here forbids them.
-/

open scoped BigOperators

namespace OMA.Physics.flagged_hesse_ququart_projective_simulability

/-- `A` is positive semidefinite: `z† A z ≥ 0` for every `z`. -/
def psd (A : Matrix (Fin 4) (Fin 4) ℂ) : Prop :=
  ∀ z : Fin 4 → ℂ, 0 ≤ (∑ i, ∑ j, star (z i) * A i j * z j).re

/-- The rank-one matrix `ψ ψ†`. -/
def rankOne (ψ : Fin 4 → ℂ) : Matrix (Fin 4) (Fin 4) ℂ :=
  fun i j => ψ i * star (ψ j)

/-- The `j`-th vector of the standard basis of `ℂ⁴`, with `j` read as a natural number. -/
def basisVec (j : ℕ) : Fin 4 → ℂ :=
  fun i => if (i : ℕ) = j then 1 else 0

/-- `ω = (-1 + i √3) / 2`, a primitive cube root of unity. -/
def omega : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

/-- `z_{r,k} = e_{(r+1) mod 3} - ω^k e_{(r+2) mod 3}`. -/
def zvec (r k : Fin 3) : Fin 4 → ℂ :=
  fun i => basisVec ((r + 1 : Fin 3) : ℕ) i - omega ^ (k : ℕ) * basisVec ((r + 2 : Fin 3) : ℕ) i

/-- The Hesse effect `z_{r,k} z_{r,k}† / 6`. -/
noncomputable def hesseEffect (r k : Fin 3) : Matrix (Fin 4) (Fin 4) ℂ :=
  (1 / 6 : ℂ) • rankOne (zvec r k)

/-- The flagged Hesse POVM: nine Hesse effects and the tenth effect `e_3 e_3†`. -/
noncomputable def hessePOVM : Option (Fin 3 × Fin 3) → Matrix (Fin 4) (Fin 4) ℂ
  | none => rankOne (basisVec 3)
  | some p => hesseEffect p.1 p.2

/-- `E` is a POVM: positive semidefinite effects summing to the identity. -/
def isPOVM {ι : Type} (E : ι → Matrix (Fin 4) (Fin 4) ℂ) : Prop :=
  (∀ a, psd (E a)) ∧ (∑ a, E a = 1)

/-- The depolarised effects `D_v(E)_a = v E_a + (1 - v) (Tr E_a) / 4 • I`. -/
noncomputable def depol {ι : Type} (v : ℝ) (E : ι → Matrix (Fin 4) (Fin 4) ℂ) :
    ι → Matrix (Fin 4) (Fin 4) ℂ :=
  fun a => v • E a + ((1 - v) * (Matrix.trace (E a)).re / 4) • (1 : Matrix (Fin 4) (Fin 4) ℂ)

/-- `E` is projective-simulable: a finite mixture of projective measurements reproduces it. -/
def projectiveSimulable {ι : Type} (E : ι → Matrix (Fin 4) (Fin 4) ℂ) : Prop :=
  ∃ (L : ℕ) (p : Fin L → ℝ) (P : Fin L → ι → Matrix (Fin 4) (Fin 4) ℂ),
    (∀ j, 0 ≤ p j) ∧
      (∑ j, p j = 1) ∧
      (∀ j a, Matrix.conjTranspose (P j a) = P j a ∧ P j a * P j a = P j a) ∧
      (∀ j a b, a ≠ b → P j a * P j b = 0) ∧
      (∀ j, ∑ a, P j a = 1) ∧
      (∀ a, E a = ∑ j, (p j : ℂ) • P j a)

/-- The question: for every visibility `v ∈ [0,1]`, if the depolarised flagged Hesse POVM is
projective-simulable, then so is the depolarisation of every finite-outcome ququart POVM at the same
visibility. A counterexample to this implication is the second form of the question. -/
theorem main {ι : Type} [Fintype ι] (v : ℝ) (hv0 : 0 ≤ v) (hv1 : v ≤ 1)
    (hF : projectiveSimulable (depol v hessePOVM))
    (E : ι → Matrix (Fin 4) (Fin 4) ℂ) (hE : isPOVM E) :
    projectiveSimulable (depol v E) := by
  sorry

end OMA.Physics.flagged_hesse_ququart_projective_simulability
