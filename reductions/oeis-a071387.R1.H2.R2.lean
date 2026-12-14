import OMAReductions.R_oeis_a071387_R1

-- Reduction oeis-a071387.R1.H2.R2 of step oeis-a071387.R1.H2
-- Credit: @theopavlove

/-! # Carmichael's totient conjecture for `2520 ∣ x`: the 13-adic cases

Target: step `oeis-a071387.R1.H2`, i.e. every `x` with `2520 ∣ x` has a partner `y ≠ x` with
`Nat.totient y = Nat.totient x`.

Write `x = 2^a * 3^b * 5^c * 7^d * m` with `m` coprime to `2 * 3 * 5 * 7`. Then `2520 ∣ x` gives
`3 ≤ a`, `2 ≤ b`, `1 ≤ c`, `1 ≤ d`, and

    φ x = 2^(a+3) * 3^b * 5^(c-1) * 7^(d-1) * φ m.

* `13 ∤ x`: take `y = 13 * x / 12 = 2^(a-2) * 3^(b-1) * 5^c * 7^d * 13 * m`. Since
  `13 - 1 = 12 = 2^2 * 3`, the new factor costs exactly `2^(a -> a-2)` and `3^(b -> b-1)`:
  `φ y = 2^(a-3) * (2 * 3^(b-2)) * (4 * 5^(c-1)) * (6 * 7^(d-1)) * 12 * φ m = φ x`.
* `13 ∣ x` but `13^2 ∤ x`: `y = 12 * x / 13` is the same identity read backwards (the `13` is
  removed and `2^2 * 3` is paid back into the 2- and 3-parts).
* The residual case is `13^2 ∣ x`, where removing a `13` would divide `φ` by `13` instead of by
  `12`, so neither move applies. -/

namespace OMA.R_oeis_a071387_R1_H2_R2

/-- `13` does not divide `x`: introduce `13`, spending `2^2 * 3`. -/
def H1 : Prop := ∀ x : ℕ, 1 ≤ x → 2520 ∣ x → ¬ 13 ∣ x →
  ∃ y : ℕ, 1 ≤ y ∧ y ≠ x ∧ Nat.totient y = Nat.totient x

/-- `13` divides `x` exactly once: remove it and pay `2^2 * 3` back. -/
def H2 : Prop := ∀ x : ℕ, 1 ≤ x → 2520 ∣ x → 13 ∣ x → ¬ 13 ^ 2 ∣ x →
  ∃ y : ℕ, 1 ≤ y ∧ y ≠ x ∧ Nat.totient y = Nat.totient x

/-- The residual case `13^2 ∣ x`. -/
def H3 : Prop := ∀ x : ℕ, 1 ≤ x → 2520 ∣ x → 13 ^ 2 ∣ x →
  ∃ y : ℕ, 1 ≤ y ∧ y ≠ x ∧ Nat.totient y = Nat.totient x

theorem main : H1 → H2 → H3 → OMA.R_oeis_a071387_R1.H2 := by
  intro h1 h2 h3 x hx hd
  by_cases h : 13 ∣ x
  · by_cases h169 : 13 ^ 2 ∣ x
    · exact h3 x hx hd h169
    · exact h2 x hx hd h h169
  · exact h1 x hx hd h

end OMA.R_oeis_a071387_R1_H2_R2
