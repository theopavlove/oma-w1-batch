import OMAStatements.S_oeis_a237497

-- Reduction oeis-a237497.R1 of the conjecture of A237497. Credit: @theopavlove
-- The target collects three separate claims of the entry: a(n) > 0 for every n > 10; a(n) is never
-- 1 beyond 51; and for every n > 10 there is k < n with 2k+1 prime and pi(k(n-k)) prime. The first
-- and the second are counting statements about a(n), while the third is a stronger existence
-- statement about a single k, and it already implies the first (a witness k with 0 < k and
-- 2k <= n makes a(n) positive), so it is the second half that carries the content of the row-count
-- claim. Splitting the two counting claims from the witness statement isolates the quantifier over
-- n (a statement about intervals of prime counting) from the exact value 1 (a statement about the
-- shape of the count).

namespace OMA.R_oeis_a237497_R1

open OMA.S_oeis_a237497

def H1 : Prop := (∀ n : ℕ, 10 < n → 0 < a n) ∧ (∀ n : ℕ, 51 < n → a n ≠ 1)

def H2 : Prop := ∀ n : ℕ, 10 < n → ∃ k, 0 < k ∧ k < n ∧ (2 * k + 1).Prime ∧
  (Nat.primeCounting (k * (n - k))).Prime

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a237497.main :=
  fun h1 h2 => ⟨h1.1, h1.2, h2⟩

end OMA.R_oeis_a237497_R1
