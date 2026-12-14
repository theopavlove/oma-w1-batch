import Mathlib

/-!
Formal statement of the physics problem two-ququint-maximal-stabilizer-entropy: Exact maximum
stabilizer Rényi entropy of two ququints.
https://lefttosolve.com/physics/p/two-ququint-maximal-stabilizer-entropy
State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @theopavlove.

Source: let `F = ℤ/5ℤ` and `ω = e^{2πi/5}`. A pure state of two five-level systems is a function
`ψ : F² → ℂ` with `∑_{x ∈ F²} |ψ(x)|² = 1`. For `u, v ∈ F²` the two-particle Weyl operator acts on the
computational basis by `W_{u,v} |x⟩ = ω^{v·x} |x + u⟩`, the dot product and the addition being taken
modulo five. The stabilizer purity is

`P(ψ) = (1/25) ∑_{u,v ∈ F²} |∑_{x ∈ F²} conj(ψ(x+u)) ω^{v·x} ψ(x)|⁴`,

and the order-two stabilizer Rényi entropy is `-log P(ψ)` with the natural logarithm.

The question is whether `P(ψ) ≥ 49/625` for every normalized pure state `ψ`, equivalently whether that
entropy is at most `log (625/49)`; a normalized state with strictly smaller purity would disprove the
bound. `main` asserts the bound, which is the question as posed. Since `log` is increasing, the bound is
stated for the purity itself, which is the checkable form: no logarithm appears and the assertion is a
polynomial inequality in the state's real and imaginary parts.

Encoding notes: `F` is `ZMod 5`, so `F²` is `ZMod 5 × ZMod 5` with its modular addition, and `v·x` is
`v.1 * x.1 + v.2 * x.2` in `ZMod 5`; the exponent of `ω` is taken as that element's `val` in `{0,…,4}`,
which is the same number modulo five because `ω⁵ = 1`. `Complex.normSq z` is `|z|²`, so `|z|⁴` is
`Complex.normSq z ^ 2`; `starRingEnd ℂ` is complex conjugation. `ω` is `Complex.exp (2 * π * I / 5)`.
-/

namespace OMA.Physics.two_ququint_maximal_stabilizer_entropy

open scoped BigOperators

/-- `ω = e^{2πi/5}`, the primitive fifth root of unity of the source. -/
noncomputable def omega : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / 5)

/-- The bracket `∑_{x ∈ F²} conj (ψ (x + u)) ω^{v·x} ψ x` of the source, i.e. the expectation
`⟨W_{u,v}⟩` in its convention. -/
noncomputable def bracket (u v : ZMod 5 × ZMod 5) (ψ : ZMod 5 × ZMod 5 → ℂ) : ℂ :=
  ∑ x : ZMod 5 × ZMod 5,
    (starRingEnd ℂ) (ψ (x + u)) * omega ^ ((v.1 * x.1 + v.2 * x.2 : ZMod 5).val) * ψ x

/-- The stabilizer purity `P(ψ) = (1/25) ∑_{u,v ∈ F²} |⟨W_{u,v}⟩|⁴` of a pure state of two ququints. -/
noncomputable def purity (ψ : ZMod 5 × ZMod 5 → ℂ) : ℝ :=
  (1 / 25) * ∑ u : ZMod 5 × ZMod 5, ∑ v : ZMod 5 × ZMod 5,
    (Complex.normSq (bracket u v ψ)) ^ 2

/-- The stabilizer purity of every normalized pure state of two five-level systems is at least `49/625`,
equivalently the order-two stabilizer Rényi entropy is at most `log (625/49)`. -/
theorem main :
    ∀ ψ : ZMod 5 × ZMod 5 → ℂ,
      (∑ x : ZMod 5 × ZMod 5, Complex.normSq (ψ x)) = 1 →
      49 / 625 ≤ purity ψ := by
  sorry

end OMA.Physics.two_ququint_maximal_stabilizer_entropy
