import Mathlib

open Matrix
open scoped ComplexOrder

noncomputable def cotfasDVGSW (h : ℝ) (σ : Matrix (Fin 2) (Fin 2) ℝ) (q p : ℝ) : ℝ :=
  2 / (h * Real.sqrt σ.det) * Real.exp (-(2 * Real.pi / h) * (![q, p] ⬝ᵥ (σ⁻¹ *ᵥ ![q, p])))
noncomputable def cotfasDVGSParity (s : ℕ) (n k : (Finset.Icc (-(s : ℤ)) (s : ℤ))) : Matrix ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ℂ :=
  fun m j => if (j : ℤ) = ((2 * (n : ℤ) - m : ℤ) : ZMod (2*s+1)).valMinAbs then
    Complex.exp (4 * Real.pi * Complex.I * (k : ℤ) * ((m : ℤ) - n) / (2 * s + 1)) else 0
noncomputable def cotfasDVGSWSum (s : ℕ) (h : ℝ) (σ : Matrix (Fin 2) (Fin 2) ℝ) (n k : (Finset.Icc (-(s : ℤ)) (s : ℤ))) : ℝ :=
  ∑' αβ : ℤ × ℤ, (-1 : ℝ) ^ (αβ.1 * αβ.2) *
    cotfasDVGSW h σ (((n : ℤ) + αβ.1 * (2 * s + 1) / 2) * Real.sqrt (h / (2 * s + 1)))
      (((k : ℤ) + αβ.2 * (2 * s + 1) / 2) * Real.sqrt (h / (2 * s + 1)))
noncomputable def cotfasDVGSUnnormalized (s : ℕ) (h : ℝ) (σ : Matrix (Fin 2) (Fin 2) ℝ) : Matrix ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ℂ :=
  ∑ n : (Finset.Icc (-(s : ℤ)) (s : ℤ)), ∑ k : (Finset.Icc (-(s : ℤ)) (s : ℤ)), (cotfasDVGSWSum s h σ n k : ℂ) • cotfasDVGSParity s n k
noncomputable def cotfasDVGSRhoTilde (s : ℕ) (h : ℝ) (σ : Matrix (Fin 2) (Fin 2) ℝ) : Matrix ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ((Finset.Icc (-(s : ℤ)) (s : ℤ))) ℂ :=
  ((cotfasDVGSUnnormalized s h σ).trace)⁻¹ • cotfasDVGSUnnormalized s h σ
def wishpool_target_prop : Prop :=
  ∀ s : ℕ, 1 ≤ s → ∀ h : ℝ, 0 < h → ∀ σ : Matrix (Fin 2) (Fin 2) ℝ,
    σ.PosDef → (σ.map (fun x : ℝ => (x : ℂ)) + Complex.I • !![(0 : ℂ), 1; -1, 0]).PosSemidef → ((cotfasDVGSRhoTilde s h σ).PosSemidef ∧ (cotfasDVGSRhoTilde s h σ).trace = 1)
