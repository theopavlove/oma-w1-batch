import OMAStatements.S_arxiv_2506_22564

-- Reduction arxiv-2506.22564.R1. Credit: @theopavlove
-- The target is a conjunction: (∀ n c : ℕ, 1 ≤ c → c ≤ n → momentCount n c ≤ rowCount n c → Efficient n (blockRank n c) false) ∧ (∀ n r : ...
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_arxiv_2506_22564_R1

open OMA.S_arxiv_2506_22564

def H1 : Prop := (∀ n c : ℕ, 1 ≤ c → c ≤ n → momentCount n c ≤ rowCount n c → Efficient n (blockRank n c) false)

def H2 : Prop := (∀ n r : ℕ, (∃ c : ℕ, 1 ≤ c ∧ c ≤ n ∧ r ≤ blockRank n c ∧ Efficient n (blockRank n c) false) → Efficient n r true)

theorem main : H1 → H2 → type_of% @OMA.S_arxiv_2506_22564.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_arxiv_2506_22564_R1
