import OMAReductions.R_oeis_a369615_R1

-- Reduction oeis-a369615.R1.H2.R1 of step oeis-a369615.R1.H2
-- Credit: @theopavlove

/-!
# Splitting step `oeis-a369615.R1.H2` at the prime-power analysis

The step asks: for `a ≥ 19` with `a ≡ 1, 2 (mod 4)`, the integer `3 * 2 ^ a + 1` is not a prime power
while `3 * 2 ^ (a - 1) + 1` is prime. Two independent ingredients are hidden in the conjunction.

* The **exponent analysis** (`H2` below): a prime power `p ^ k` with `k ≥ 2` above the threshold is
  impossible. `3 * 2 ^ a + 1` is odd, so `p` is odd. For odd `k ≥ 3` the factorisation
  `p ^ k + 1 = (p + 1) * (p ^ (k-1) - p ^ (k-2) + … - p + 1)` writes `2 * (3 * 2 ^ (a-1) + 1)` as a
  product of two factors exceeding `1`, contradicting primality of the second one. For even `k` the
  number `3 * 2 ^ a + 1` is a square `q ^ 2` with `q` odd, so `(q - 1) * (q + 1) = 3 * 2 ^ a`; writing
  `q - 1 = 2 * r` gives `r * (r + 1) = 3 * 2 ^ (a - 2)` with `r` and `r + 1` coprime, so the odd one of
  them is `1` or `3` and the even one is `2 ^ (a - 2)`; then `a = 3` or `a = 4`. Both are below `19`.
  Hence for `a ≥ 5` the hypothesis `IsPrimePow (3 * 2 ^ a + 1)` already forces `3 * 2 ^ a + 1` to be
  prime, whatever the second conjunct says.

* The **prime-pair statement** (`H1` below): no `a ≥ 19` in the two surviving residue classes has both
  `3 * 2 ^ (a - 1) + 1` and `3 * 2 ^ a + 1` prime. This is the real content of the step; it is not a
  congruence fact (for `a ≡ 1 (mod 4)` the two numbers are `4` and `2` modulo `5`, for `a ≡ 2 (mod 4)`
  they are `2` and `3`), and the divisors that do occur move with `a`.

`main` derives the step from the two, so a proof of `H2` narrows the step to `H1` alone.
-/

namespace OMA.R_oeis_a369615_R1_H2_R1

/-- The prime-pair statement: in the two residue classes that the step keeps, `3 * 2 ^ (a - 1) + 1` and
`3 * 2 ^ a + 1` are not both prime for `a ≥ 19`. -/
def H1 : Prop :=
  ∀ a : ℕ, 19 ≤ a → (a % 4 = 1 ∨ a % 4 = 2) →
    ¬ ((3 * 2 ^ (a - 1) + 1).Prime ∧ (3 * 2 ^ a + 1).Prime)

/-- The exponent analysis: if `3 * 2 ^ (a - 1) + 1` is prime and `3 * 2 ^ a + 1` is a prime power with
`a ≥ 5`, then `3 * 2 ^ a + 1` is itself prime. -/
def H2 : Prop :=
  ∀ a : ℕ, 5 ≤ a → IsPrimePow (3 * 2 ^ a + 1) → (3 * 2 ^ (a - 1) + 1).Prime →
    (3 * 2 ^ a + 1).Prime

theorem main : H1 → H2 → OMA.R_oeis_a369615_R1.H2 := by
  intro h1 h2
  unfold OMA.R_oeis_a369615_R1.H2
  intro a ha hmod hconj
  obtain ⟨hpp, hnp⟩ := hconj
  exact h1 a ha hmod ⟨hnp, h2 a (by omega) hpp hnp⟩

end OMA.R_oeis_a369615_R1_H2_R1
