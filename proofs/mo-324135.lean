import OMAStatements.S_mo_324135
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_324135.main := by
  open OMA.S_mo_324135 in
  refine ⟨by simp [omega, a, f], by simp [omega, b, g], fun x hA hB => ?_, fun x => ⟨x 0 - x 2, x 1, x 2, x 3, ?_⟩,
    by simp [volume, omega, a, f, b, g], ?_⟩
  · obtain ⟨h2, h3⟩ := hA
    obtain ⟨h0, h1⟩ := hB
    funext i; fin_cases i <;> simp [h0, h1, h2, h3]
  · funext i; fin_cases i <;> simp [a, f, b, g]
  · rintro ⟨J, ⟨hJ2, hJω, hJpos⟩, hJA, hJB⟩
    have p : a 0 = 1 := rfl
    have q : a 1 = 0 := rfl
    have r : a 2 = 0 := rfl
    have s : a 3 = 0 := rfl
    have u : b 0 = 1 := rfl
    have v : b 1 = 0 := rfl
    have w : b 2 = 1 := rfl
    have c : b 3 = 0 := rfl
    have y : g 0 = 0 := rfl
    have z : g 1 = 0 := rfl
    have k : g 2 = 0 := rfl
    have l : g 3 = 1 := rfl
    have ha := hJA a ⟨r, s⟩
    have hb := hJB b ⟨by rw [u, w], v⟩
    have hβ := hJpos a (by intro h; simpa [p] using congrFun h 0)
    have hδ := hJpos b (by intro h; simpa [u] using congrFun h 0)
    simp only [omega, p, q, r, s, u, v, w, c] at hβ hδ
    have hab := hJω a b
    simp only [omega, p, q, r, s, u, v, w, c] at hab
    obtain ⟨ha2, ha3⟩ := ha
    obtain ⟨hb0, hb1⟩ := hb
    rw [hb1] at hδ
    rw [ha2, ha3, hb1] at hab
    have hJb0 : J b 0 = 0 := by
      have : J a 1 * J b 0 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · linarith
      · exact h
    have hJb : J b = (J b 3) • g := by
      funext i; fin_cases i <;> simp [y, z, k, l, hJb0, hb1, ← hb0]
    have hJJ := hJ2 b
    rw [hJb, map_smul] at hJJ
    have e0 := congrFun hJJ 0
    have e1 := congrFun hJJ 1
    simp only [Pi.smul_apply, smul_eq_mul, Pi.neg_apply, u, v] at e0 e1
    have hag := hJω a g
    simp only [omega, p, q, r, s, y, z, k, l] at hag
    rw [ha2, ha3] at hag
    have : J a 1 = 0 := by
      linear_combination (J b 3) * hag - (J a 0) * e1 + (J a 1) * e0
    linarith
