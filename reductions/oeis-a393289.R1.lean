import OMAStatements.S_oeis_a393289

-- Reduction oeis-a393289.R1 of A393289: Genus of the n-path complement graph.
-- Credit: @theopavlove
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.

/-!
# Splitting the genus formula: Euler lower bound plus explicit embedding

For an orientable cellular embedding of `K_n` minus a spanning path (`n ≥ 8`) the Euler formula
`V - E + F = 2 - 2g` and the fact that every face has at least three sides force
`g ≥ ⌈(n² - 9n + 14)/12⌉` (with `g ≥ 3` at `n = 10`, where the formula gives 2 and the conjecture
asks for one more handle). That half is pure counting and is independent of which rotation system is
used: it is `H1`. The other half is a construction: exhibit, for each `n ≥ 8`, a rotation system
whose face count attains the bound exactly (`H2`, the part that needs explicit embeddings such as
the triangular ones for `n ≡ 0, 9 (mod 12)`). `main` assembles the two.
-/

namespace OMA.R_oeis_a393289_R1

open OMA.S_oeis_a393289

/-- The Euler lower bound: every rotation system of the complement of the `n`-path gives a genus at
least the conjectured value. -/
def H1 : Prop := ∀ (n : ℕ), 8 ≤ n → ∀ (σ : Fin n → Equiv.Perm (Fin n)), IsRot n σ → ∀ g : ℕ,
    2 * (n : ℤ) - (Nat.card (Dart n) : ℤ) + 2 * (faces n σ : ℤ) = 4 - 4 * (g : ℤ) →
    (if n = 10 then (3 : ℤ) else ⌈(((n : ℚ) ^ 2 - 9 * n + 14) / 12)⌉) ≤ (g : ℤ)

/-- The construction: for every `n ≥ 8` some rotation system attains the conjectured genus. -/
def H2 : Prop := ∀ (n : ℕ), 8 ≤ n → ∃ (σ : Fin n → Equiv.Perm (Fin n)) (g : ℕ),
    IsRot n σ ∧
    2 * (n : ℤ) - (Nat.card (Dart n) : ℤ) + 2 * (faces n σ : ℤ) = 4 - 4 * (g : ℤ) ∧
    (if n = 10 then (3 : ℤ) else ⌈(((n : ℚ) ^ 2 - 9 * n + 14) / 12)⌉) = (g : ℤ)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a393289.main := by
  intro h1 h2 n hn
  obtain ⟨σ, g0, hrot, heq, hval⟩ := h2 n hn
  set S : Set ℕ := {g : ℕ | ∃ σ : Fin n → Equiv.Perm (Fin n), IsRot n σ ∧
      2 * (n : ℤ) - (Nat.card (Dart n) : ℤ) + 2 * (faces n σ : ℤ) = 4 - 4 * (g : ℤ)} with hS
  have hne : S.Nonempty := ⟨g0, σ, hrot, heq⟩
  obtain ⟨τ, hτ, hτg⟩ := Nat.sInf_mem hne
  have hlow : (if n = 10 then (3 : ℤ) else ⌈(((n : ℚ) ^ 2 - 9 * n + 14) / 12)⌉)
      ≤ (((sInf S : ℕ)) : ℤ) :=
    h1 n hn τ hτ (sInf S) hτg
  have hhigh : sInf S ≤ g0 := Nat.sInf_le (show g0 ∈ S from ⟨σ, hrot, heq⟩)
  have hcast : (((sInf S : ℕ)) : ℤ) ≤ (g0 : ℤ) := by exact_mod_cast hhigh
  have hgen : (genus n : ℤ) = (((sInf S : ℕ)) : ℤ) := by simp only [genus, hS]
  rw [hgen, hval]
  linarith

end OMA.R_oeis_a393289_R1
