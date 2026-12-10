import Mathlib

open MeasureTheory Set

noncomputable def bariczBhayoVuorinenArcsinh (p x : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..x, Real.rpow (1 + Real.rpow t p) (-1 / p)

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 0 < x → x < 1 →
    StrictConcaveOn ℝ (Ioi (0 : ℝ)) (fun p => bariczBhayoVuorinenArcsinh p x)
