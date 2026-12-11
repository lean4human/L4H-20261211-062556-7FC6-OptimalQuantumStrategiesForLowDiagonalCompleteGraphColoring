import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let Strategy := fun (n m : ℕ) =>
    Σ dA : ℕ, Σ dB : ℕ,
      ((Fin dA × Fin dB) → ℂ) ×
        (Fin n → Fin m → Matrix (Fin dA) (Fin dA) ℂ) ×
        (Fin n → Fin m → Matrix (Fin dB) (Fin dB) ℂ)
  let isPVM := fun (n m d : ℕ)
      (P : Fin n → Fin m → Matrix (Fin d) (Fin d) ℂ) =>
    (∀ x a, (P x a).conjTranspose = P x a) ∧
      (∀ x a, P x a * P x a = P x a) ∧
      (∀ x a b, a ≠ b → P x a * P x b = 0) ∧
      (∀ x, (∑ a : Fin m, P x a) = 1)
  let valid := fun (n m : ℕ) (S : Strategy n m) =>
    let ⟨dA, dB, ψ, A, B⟩ := S
    0 < dA ∧ 0 < dB ∧
      (∑ i : Fin dA × Fin dB, Complex.normSq (ψ i)) = 1 ∧
      isPVM n m dA A ∧ isPVM n m dB B
  let win := fun (n m : ℕ) (p : ℝ) (S : Strategy n m) =>
    let ⟨dA, dB, ψ, A, B⟩ := S
    let agreement := fun (x y : Fin n) =>
      Complex.re (∑ a : Fin m, ∑ i : Fin dA × Fin dB, ∑ j : Fin dA × Fin dB,
        star (ψ i) * A x a i.1 j.1 * B y a i.2 j.2 * ψ j)
    ∑ x : Fin n, ∑ y : Fin n,
      if x = y then p / (n : ℝ) * agreement x y
      else (1 - p) / ((n : ℝ) * ((n : ℝ) - 1)) * (1 - agreement x y)
  let inRange := fun (n m : ℕ) (p : ℝ) =>
    2 ≤ m ∧ m < n ∧ 0 < p ∧
      p < (2 * (n : ℝ) - (m : ℝ)) /
        (((m : ℝ) + 2) * (n : ℝ) - 2 * (m : ℝ))
  ∃ construct : ∀ (n m : ℕ) (p : ℝ), inRange n m p → Strategy n m,
    ∀ (n m : ℕ) (p : ℝ) (h : inRange n m p),
      valid n m (construct n m p h) ∧
        ∀ S : Strategy n m, valid n m S →
          win n m p S ≤ win n m p (construct n m p h)
