import Mathlib

/-!
Formal statement of the physics problem maximum-seven-qubit-distance-two-code:
Maximum dimension of a seven-qubit distance-two code
https://lefttosolve.com/physics/p/maximum-seven-qubit-distance-two-code

The Hilbert space is H = (C^2)^(x)7 with the computational product basis, indexed here by
`Space := Fin 7 -> Fin 2`: the vector `x` is the tensor product of the basis vectors `x i` of the
seven factors. Operators on H are `128 x 128` complex matrices `Matrix Space Space Complex`.

For `j : Fin 7` and a one-qubit operator `A`, `onQubit j A` is `A` on qubit `j` and the identity on
the other six qubits, i.e. the matrix with entries
`(onQubit j A) x y = A (x j) (y j) * prod over k != j of [x k = y k]`.

A code is the image of an orthogonal projector `P` (`P.conjTranspose = P` and `P * P = P`), and it
detects every error acting on at most one qubit when for every `j` and every
`A in {X, Y, Z}` there is a scalar `c` with `P * onQubit j A * P = c • P`. The identity on one
qubit is harmless (it gives `c = 1`), and `1, X, Y, Z` span all one-qubit operators, so these are
exactly the 7 * 3 = 21 scalar compression equations of the problem; the scalars are unrestricted,
so the code may be impure or nonadditive.

The question is the maximum `P.rank` over all such `P`; the known bounds leave 24, 25 and 26 as the
possible values. `MaxRankIs 24` is the sharp answer 24: a code of rank 24 exists (Rains) and every
code has rank at most 24, i.e. neither 25 nor 26 is attained. Its negation is a code of rank 25 or
26, and a rank-26 code would settle the question at 26.

The body of `main` stays `sorry`: people review the statement word by word before any proof counts.
-/

namespace OMA.Physics.maximum_seven_qubit_distance_two_code

/-- The seven qubits. -/
abbrev Qubit : Type := Fin 7

/-- The computational product basis of `H = (C^2)^(x)7`, indexed by the seven bits. -/
abbrev Space : Type := Qubit → Fin 2

/-- The Pauli `X`. -/
def pauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

/-- The Pauli `Y`. -/
def pauliY : Matrix (Fin 2) (Fin 2) ℂ := !![0, -Complex.I; Complex.I, 0]

/-- The Pauli `Z`. -/
def pauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

/-- `A` on qubit `j`, the identity on the other six qubits. -/
noncomputable def onQubit (j : Qubit) (A : Matrix (Fin 2) (Fin 2) ℂ) : Matrix Space Space ℂ :=
  fun x y => A (x j) (y j) * ∏ k ∈ Finset.univ.erase j, (if x k = y k then (1 : ℂ) else 0)

/-- `P` is the orthogonal projector on a code detecting every error on at most one qubit. -/
def IsCode (P : Matrix Space Space ℂ) : Prop :=
  P.conjTranspose = P ∧ P * P = P ∧
    ∀ (j : Qubit) (A : Matrix (Fin 2) (Fin 2) ℂ),
      (A = pauliX ∨ A = pauliY ∨ A = pauliZ) → ∃ c : ℂ, P * onQubit j A * P = c • P

/-- The maximum rank of such a projector is `r`. -/
def MaxRankIs (r : ℕ) : Prop :=
  (∃ P : Matrix Space Space ℂ, IsCode P ∧ P.rank = r) ∧
    ∀ P : Matrix Space Space ℂ, IsCode P → P.rank ≤ r

theorem main : MaxRankIs 24 := by
  sorry

end OMA.Physics.maximum_seven_qubit_distance_two_code
