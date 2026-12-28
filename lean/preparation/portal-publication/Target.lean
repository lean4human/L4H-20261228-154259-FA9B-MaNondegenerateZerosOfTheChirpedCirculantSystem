import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

abbrev MaPhases (h : ℕ) := Fin (h + 1) → Fin h → ℝ

abbrev MaPairs (h : ℕ) := {p : Fin (h + 1) × Fin (h + 1) // p.1 < p.2}

noncomputable def maRoot (h : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / ((2 * h + 1 : ℕ) : ℂ))

noncomputable def maKernel {h : ℕ} (θ : MaPhases h) (i : Fin (h + 1))
    (d : Fin (2 * h + 1)) : ℂ :=
  (1 + ∑ r : Fin h,
    Complex.exp (Complex.I * (θ i r : ℂ)) *
      (maRoot h ^ ((r.val + 1) * d.val) +
       maRoot h ^ ((2 * h + 1 - (r.val + 1)) * d.val))) /
  ((2 * h + 1 : ℕ) : ℂ)

noncomputable def maEquations {h : ℕ} (θ : MaPhases h) (p : MaPairs h) : ℂ :=
  let i := p.val.1
  let j := p.val.2
  ∑ d : Fin (2 * h + 1),
    maRoot h ^ ((2 * h + 1 + i.val - j.val) * (h + 1) * d.val ^ 2) *
      maKernel θ i d * star (maKernel θ j d)

def wishpool_target_prop : Prop :=
  ∀ h : ℕ, 1 ≤ h → ∃ θ : MaPhases h,
    maEquations θ = 0 ∧
      ∃ D : MaPhases h →L[ℝ] (MaPairs h → ℂ),
        HasFDerivAt maEquations D θ ∧ Function.Bijective D
