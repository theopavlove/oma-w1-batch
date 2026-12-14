import OMAStatements.S_mo_338905

-- Reduction mo-338905.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n : ℕ, ∃ e : {σ : Equiv.Perm (Fin n) // IsGeodesic σ} ≃ {P : Setoid (Fin n) // IsNoncrossing P}, ∀ σ, (e...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_mo_338905_R1

open OMA.S_mo_338905

def H1 : Prop := (∀ n : ℕ, ∃ e : {σ : Equiv.Perm (Fin n) // IsGeodesic σ} ≃ {P : Setoid (Fin n) // IsNoncrossing P}, ∀ σ, (e σ).1 = Equiv.Perm.SameCycle.setoid σ.1)

def H2 : Prop := (∀ (n : ℕ) (m : Fin n → ℕ), (∑ i : Fin n, (i.val + 1) * m i) = n → Nat.card {P : Setoid (Fin n) // IsNoncrossing P ∧ ∀ i : Fin n, blocksOfSize P (i.val + 1) = m i} = n.factorial / ((n + 1 - ∑ i : Fin n, m i).factorial * ∏ i : Fin n, (m i).factorial))

theorem main : H1 → H2 → type_of% @OMA.S_mo_338905.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_mo_338905_R1
