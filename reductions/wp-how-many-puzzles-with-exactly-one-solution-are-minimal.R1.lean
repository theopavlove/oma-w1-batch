import OMAStatements.S_wp_how_many_puzzles_with_exactly_one_solution_are_minimal

-- Reduction wp-how-many-puzzles-with-exactly-one-solution-are-minimal.R1. Credit: @theopavlove
-- The target is a conjunction: 30 * 10 ^ 36 ≤ minimalCount ∧ minimalCount ≤ 32 * 10 ^ 36
-- Its two factors are independent: each is a goal of its own, and the second carries most of the work.
-- Splitting them lets the easy half be settled once and the hard half be attacked on its own.

namespace OMA.R_wp_how_many_puzzles_with_exactly_one_solution_are_minimal_R1

open OMA.S_wp_how_many_puzzles_with_exactly_one_solution_are_minimal

def H1 : Prop := 30 * 10 ^ 36 ≤ minimalCount

def H2 : Prop := minimalCount ≤ 32 * 10 ^ 36

theorem main : H1 → H2 → type_of% @OMA.S_wp_how_many_puzzles_with_exactly_one_solution_are_minimal.main :=
  fun h1 h2 => ⟨h1, h2⟩

end OMA.R_wp_how_many_puzzles_with_exactly_one_solution_are_minimal_R1
