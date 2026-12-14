import OMAReductions.R_oeis_a369615_R1

-- Reduction oeis-a369615.R1.H3.R1 of step oeis-a369615.R1.H3
-- Credit: @theopavlove

/-!
# Splitting step `oeis-a369615.R1.H3` at the prime-power analysis

The step asks: for `a ≥ 19` with `a ≡ 0, 3 (mod 4)`, `3 * 2 ^ a - 1` is not a prime power while
`3 * 2 ^ (a - 1) - 1` is prime. As in the sibling reduction of `H2`, the conjunction hides two
independent ingredients.

* The **exponent analysis** (`H2` below): `M = 3 * 2 ^ a - 1` is odd, so a prime power `M = p ^ k` with
  `k ≥ 2` has `p` odd. For even `k` the number `M` is a square `q ^ 2` with `q` odd, so
  `q ^ 2 + 1 = 3 * 2 ^ a`; but `q ^ 2 ≡ 1 (mod 8)`, hence the left side is `2 (mod 8)` while the right
  side is `0 (mod 8)` once `a ≥ 3`. For odd `k ≥ 3` the factorisation
  `p ^ k - 1 = (p - 1) * (p ^ (k-1) + p ^ (k-2) + … + 1)` writes `2 * (3 * 2 ^ (a-1) - 1)` as a product
  whose second factor exceeds `1` and whose first factor `p - 1` is even; `3 * 2 ^ (a-1) - 1` being prime
  forces `p - 1 = 2`, that is `p = 3`, and then `3 ^ k + 1 = 3 * 2 ^ a` is `1` modulo `3` on the left and
  `0` modulo `3` on the right. So for `a ≥ 3` the hypothesis `IsPrimePow (3 * 2 ^ a - 1)` already forces
  `3 * 2 ^ a - 1` to be prime.

* The **prime-pair statement** (`H1` below): no `a ≥ 19` in the two surviving residue classes has both
  `3 * 2 ^ (a - 1) - 1` and `3 * 2 ^ a - 1` prime.

`main` derives the step from the two, so a proof of `H2` narrows the step to `H1` alone.
-/

namespace OMA.R_oeis_a369615_R1_H3_R1

/-- The prime-pair statement: in the two residue classes that the step keeps, `3 * 2 ^ (a - 1) - 1` and
`3 * 2 ^ a - 1` are not both prime for `a ≥ 19`. -/
def H1 : Prop :=
  ∀ a : ℕ, 19 ≤ a → (a % 4 = 0 ∨ a % 4 = 3) →
    ¬ ((3 * 2 ^ (a - 1) - 1).Prime ∧ (3 * 2 ^ a - 1).Prime)

/-- The exponent analysis: if `3 * 2 ^ (a - 1) - 1` is prime and `3 * 2 ^ a - 1` is a prime power with
`a ≥ 3`, then `3 * 2 ^ a - 1` is itself prime. -/
def H2 : Prop :=
  ∀ a : ℕ, 3 ≤ a → IsPrimePow (3 * 2 ^ a - 1) → (3 * 2 ^ (a - 1) - 1).Prime →
    (3 * 2 ^ a - 1).Prime

theorem main : H1 → H2 → OMA.R_oeis_a369615_R1.H3 := by
  intro h1 h2
  unfold OMA.R_oeis_a369615_R1.H3
  intro a ha hmod hconj
  obtain ⟨hpp, hnp⟩ := hconj
  exact h1 a ha hmod ⟨hnp, h2 a (by omega) hpp hnp⟩

end OMA.R_oeis_a369615_R1_H3_R1
