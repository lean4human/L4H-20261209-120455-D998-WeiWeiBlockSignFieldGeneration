import Mathlib

/-- The block-sign Dirichlet series of Wei and Wei, Definition 3.14. -/
noncomputable def weiWeiBlockSignSeries (M n : ℕ) : ℝ :=
  ∑' j : {j : ℕ // Odd j},
    Real.sign (Real.sin (Real.pi * (j.val : ℝ) / (2 * (M : ℝ)))) /
      (j.val : ℝ) ^ (2 * n + 1)

/-- The cyclotomic conductor in Theorem 3.17. -/
def weiWeiBlockSignConductor (M : ℕ) : ℕ :=
  if Even M then 4 * M else M

/-- The rational cyclotomic field inside the complex numbers. -/
noncomputable def weiWeiBlockSignCyclotomicField (d : ℕ) : IntermediateField ℚ ℂ :=
  IntermediateField.adjoin ℚ {Complex.exp (2 * Real.pi * Complex.I / (d : ℂ))}

/-- Wei–Wei, §6(1). The normalized series generates the real subfield. -/
def wishpool_target_prop : Prop :=
  ∀ M n : ℕ, 0 < M → 0 < n → ∀ x : ℂ,
    x ∈ IntermediateField.adjoin ℚ
      {((weiWeiBlockSignSeries M n / Real.pi ^ (2 * n + 1) : ℝ) : ℂ)} ↔
      x ∈ weiWeiBlockSignCyclotomicField (weiWeiBlockSignConductor M) ∧ x.im = 0
