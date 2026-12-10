import Mathlib

open _root_.PowerSeries

noncomputable def BalaA337389Target.delta (k : ℕ) : PowerSeries ℚ :=
  1 - C (2 * ((k : ℚ) + 4)) * X + (C ((k : ℚ) - 4) * X) ^ 2

def BalaA337389Target.IsColumn (k : ℕ) (d A : PowerSeries ℚ) : Prop :=
  constantCoeff d = 1 ∧ d ^ 2 = BalaA337389Target.delta k ∧
    constantCoeff A = 1 ∧
      A ^ 2 = (1 + C ((k : ℚ) - 4) * X + d) * (2 * BalaA337389Target.delta k)⁻¹

noncomputable def BalaA337389Target.phi (k : ℕ) : PowerSeries ℚ :=
  (1 + C ((k : ℚ) - 2) * X + X ^ 2) * (1 + X) ^ 2 * ((1 - X) ^ 2)⁻¹

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ),
    (∃ (d : PowerSeries ℚ) (A : PowerSeries ℚ), BalaA337389Target.IsColumn k d A) ∧
      ∀ (d : PowerSeries ℚ) (A : PowerSeries ℚ), BalaA337389Target.IsColumn k d A →
        ∀ (n : ℕ), coeff n A = coeff n (BalaA337389Target.phi k ^ n)
