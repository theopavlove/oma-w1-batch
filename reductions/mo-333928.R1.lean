import OMAStatements.S_mo_333928

-- Reduction mo-333928.R1. Credit: @theopavlove
-- The target is the three-dimensional Keller map degree bound: for every polynomial map
-- F : C^3 -> C^3 with constant nonzero Jacobian, the extension C(x,y,z) / C(F) is finite and its
-- degree is at most the square of the least total degree. The two conclusions are independent: the
-- finiteness is the standard consequence of the Jacobian criterion (a nonzero Jacobian makes the
-- extension separable and finite), while the numerical bound is the content of the Zhang-Katsylo
-- method and is strictly stronger. A proof of one gives nothing about the other.

namespace OMA.R_mo_333928_R1

open OMA.S_mo_333928

def H1 : Prop := ∀ F : Fin 3 → MvPolynomial (Fin 3) ℂ,
  (∃ c : ℂ, c ≠ 0 ∧ jac F = MvPolynomial.C c) → FiniteDimensional (sub F) K

def H2 : Prop := ∀ F : Fin 3 → MvPolynomial (Fin 3) ℂ,
  (∃ c : ℂ, c ≠ 0 ∧ jac F = MvPolynomial.C c) →
    Module.finrank (sub F) K ≤
      (min (min (F 0).totalDegree (F 1).totalDegree) (F 2).totalDegree) ^ 2

theorem main : H1 → H2 → type_of% @OMA.S_mo_333928.main :=
  fun h1 h2 F hF => ⟨h1 F hF, h2 F hF⟩

end OMA.R_mo_333928_R1
