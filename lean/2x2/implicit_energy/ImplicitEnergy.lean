import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Convex.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
The exact Lyapunov argument for an implicit scalar oscillator.
A `StrongPotential` hypothesis records precisely the supporting-parabola
inequality which must be verified for the inverse Sinkhorn residual.
No hypothesis asserts convergence or energy dissipation.
-/
namespace BDRS
noncomputable section
open Filter
open scoped Topology

/-- Strong convexity written with its specified derivative, on an arbitrary domain. -/
def StrongPotential (D : Set ℝ) (V g : ℝ → ℝ) (μ : ℝ) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, V y + g y * (x-y) + μ / 2 * (x-y)^2 ≤ V x

/-- Potential plus kinetic energy. -/
def energy (V : ℝ → ℝ) (x prev : ℝ) : ℝ := V x + (x-prev)^2/2

lemma potential_lower_bound {D : Set ℝ} {V g : ℝ → ℝ} {μ z x : ℝ}
    (h : StrongPotential D V g μ) (hz : z ∈ D) (hx : x ∈ D)
    (hVz : V z = 0) (hgz : g z = 0) :
    μ / 2 * (x-z)^2 ≤ V x := by
  have hb := h x hx z hz
  simpa [hVz, hgz] using hb

lemma potential_gradient_bound {D : Set ℝ} {V g : ℝ → ℝ} {μ z x : ℝ}
    (hμ : 0 ≤ μ) (h : StrongPotential D V g μ) (hz : z ∈ D) (hx : x ∈ D)
    (hVz : V z = 0) : 2 * μ * V x ≤ (g x)^2 := by
  have hb := h z hz x hx
  rw [hVz] at hb
  have hm := mul_le_mul_of_nonneg_left hb (show 0 ≤ 2 * μ by positivity)
  nlinarith [sq_nonneg (g x - μ * (x-z))]

lemma energy_nonneg {D : Set ℝ} {V g : ℝ → ℝ} {μ z x prev : ℝ}
    (hμ : 0 ≤ μ) (h : StrongPotential D V g μ) (hz : z ∈ D) (hx : x ∈ D)
    (hVz : V z = 0) (hgz : g z = 0) : 0 ≤ energy V x prev := by
  have hb := potential_lower_bound h hz hx hVz hgz
  have hm : 0 ≤ μ / 2 * (x-z)^2 := by positivity
  unfold energy
  nlinarith [sq_nonneg (x-prev)]

/-- Backward Euler identity plus strong convexity gives exact energy dissipation. -/
theorem energy_dissipation {D : Set ℝ} {V g : ℝ → ℝ} {μ x prev y : ℝ}
    (h : StrongPotential D V g μ) (hx : x ∈ D) (hy : y ∈ D)
    (hrec : g y = 2*x-prev-y) :
    (g y)^2/2 + μ/2*(y-x)^2 ≤ energy V x prev - energy V y x := by
  have hb := h x hx y hy
  unfold energy
  rw [hrec] at *
  nlinarith

/-- The rate is 1/(1+μ), with no compactness assumption on the domain. -/
theorem energy_contraction {D : Set ℝ} {V g : ℝ → ℝ} {μ z x prev y : ℝ}
    (hμ : 0 ≤ μ) (h : StrongPotential D V g μ) (hz : z ∈ D)
    (hx : x ∈ D) (hy : y ∈ D) (hVz : V z = 0)
    (hrec : g y = 2*x-prev-y) :
    (1+μ)*energy V y x ≤ energy V x prev := by
  have hd := energy_dissipation h hx hy hrec
  have hg := potential_gradient_bound hμ h hz hy hVz
  unfold energy at *
  nlinarith

/-- Global geometric energy decay along every orbit satisfying the implicit recurrence. -/
theorem energy_geometric {D : Set ℝ} {V g : ℝ → ℝ} {μ z : ℝ} {x : ℕ → ℝ}
    (hμ : 0 < μ) (h : StrongPotential D V g μ) (hz : z ∈ D)
    (hmem : ∀ n, x n ∈ D) (hVz : V z = 0)
    (hrec : ∀ n, g (x (n+2)) = 2*x (n+1)-x n-x (n+2)) :
    ∀ n, energy V (x (n+1)) (x n) ≤ (1/(1+μ))^n * energy V (x 1) (x 0) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hp : 0 < 1+μ := by linarith
    have hc := energy_contraction hμ.le h hz (hmem (n+1)) (hmem (n+2)) hVz (hrec n)
    have hd : energy V (x (n+2)) (x (n+1)) ≤
        1/(1+μ)*energy V (x (n+1)) (x n) := by
      calc
        energy V (x (n+2)) (x (n+1)) ≤ energy V (x (n+1)) (x n)/(1+μ) :=
          (le_div_iff₀ hp).2 (by nlinarith [hc])
        _ = _ := by ring
    calc
      energy V (x (n+1+1)) (x (n+1)) ≤
          1/(1+μ)*energy V (x (n+1)) (x n) := by simpa [Nat.add_assoc] using hd
      _ ≤ 1/(1+μ)*((1/(1+μ))^n * energy V (x 1) (x 0)) :=
        mul_le_mul_of_nonneg_left ih (by positivity)
      _ = (1/(1+μ))^(n+1)*energy V (x 1) (x 0) := by ring

/-- Position error is controlled by the decaying energy. -/
lemma position_sq_bound {D : Set ℝ} {V g : ℝ → ℝ} {μ z x prev : ℝ}
    (hμ : 0 < μ) (h : StrongPotential D V g μ) (hz : z ∈ D) (hx : x ∈ D)
    (hVz : V z = 0) (hgz : g z = 0) :
    (x-z)^2 ≤ 2/μ * energy V x prev := by
  have hb := potential_lower_bound h hz hx hVz hgz
  rw [div_mul_eq_mul_div]
  apply (le_div_iff₀ hμ).2
  unfold energy
  nlinarith [sq_nonneg (x-prev)]

/-- Every implicit scalar orbit converges to the potential's unique minimizer. -/
theorem implicit_orbit_converges {D : Set ℝ} {V g : ℝ → ℝ} {μ z : ℝ} {x : ℕ → ℝ}
    (hμ : 0 < μ) (h : StrongPotential D V g μ) (hz : z ∈ D)
    (hmem : ∀ n, x n ∈ D) (hVz : V z = 0) (hgz : g z = 0)
    (hrec : ∀ n, g (x (n+2)) = 2*x (n+1)-x n-x (n+2)) :
    Tendsto (fun n => x (n+1)) atTop (𝓝 z) := by
  let r := 1/(1+μ)
  have hr0 : 0 ≤ r := by dsimp [r]; positivity
  have hr1 : r < 1 := by
    dsimp [r]
    apply (div_lt_one (by linarith : 0 < 1+μ)).2
    linarith
  have hg := energy_geometric hμ h hz hmem hVz hrec
  have hb : ∀ n, (x (n+1)-z)^2 ≤
      (2/μ * energy V (x 1) (x 0))*r^n := by
    intro n
    calc
      (x (n+1)-z)^2 ≤ 2/μ * energy V (x (n+1)) (x n) :=
        position_sq_bound hμ h hz (hmem (n+1)) hVz hgz
      _ ≤ 2/μ * (r^n * energy V (x 1) (x 0)) :=
        mul_le_mul_of_nonneg_left (hg n) (by positivity)
      _ = _ := by ring
  have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).const_mul
    (2/μ * energy V (x 1) (x 0))
  have ht' : Tendsto (fun n : ℕ => (2/μ * energy V (x 1) (x 0))*r^n)
      atTop (𝓝 0) := by simpa using ht
  have hs : Tendsto (fun n => (x (n+1)-z)^2) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht'
      (fun n => sq_nonneg _) hb
  have ha := Real.continuous_sqrt.continuousAt.tendsto.comp hs
  have ha' : Tendsto (fun n => |x (n+1)-z|) atTop (𝓝 0) := by
    simpa only [Function.comp_def, Real.sqrt_sq_eq_abs, Real.sqrt_zero] using ha
  apply tendsto_iff_norm_sub_tendsto_zero.2
  simpa only [Real.norm_eq_abs] using ha'

/-- A derivative which is monotone after subtracting μ x has a strongly convex primitive. -/
theorem strongPotential_of_hasDerivAt {D : Set ℝ} {V g : ℝ → ℝ} {μ : ℝ}
    (hD : Convex ℝ D) (hV : ∀ x ∈ D, HasDerivAt V (g x) x)
    (hg : MonotoneOn (fun x => g x - μ*x) D) : StrongPotential D V g μ := by
  let W : ℝ → ℝ := fun x => V x - μ/2*x^2
  have hW : ∀ x ∈ D, HasDerivAt W (g x-μ*x) x := by
    intro x hx
    convert (hV x hx).sub (((hasDerivAt_id x).pow 2).const_mul (μ/2)) using 1
    · funext a
      dsimp [W]
    · simp only [id_eq]
      ring
  have hc : ContinuousOn W D := fun x hx => (hW x hx).continuousAt.continuousWithinAt
  have hd : DifferentiableOn ℝ W (interior D) :=
    fun x hx => (hW x (interior_subset hx)).differentiableAt.differentiableWithinAt
  have hm : MonotoneOn (deriv W) (interior D) := by
    intro x hx y hy hxy
    rw [(hW x (interior_subset hx)).deriv, (hW y (interior_subset hy)).deriv]
    exact hg (interior_subset hx) (interior_subset hy) hxy
  have hv : ConvexOn ℝ D W := hm.convexOn_of_deriv hD hc hd
  intro x hx y hy
  rcases lt_trichotomy x y with hxy | hxy | hxy
  · have hs := hv.slope_le_of_hasDerivAt hx hy hxy (hW y hy)
    rw [slope_def_field] at hs
    have hb := (div_le_iff₀ (sub_pos.2 hxy)).1 hs
    dsimp [W] at hb
    nlinarith
  · subst y
    simp
  · have hs := hv.le_slope_of_hasDerivAt hy hx hxy (hW y hy)
    rw [slope_def_field] at hs
    have hb := (le_div_iff₀ (sub_pos.2 hxy)).1 hs
    dsimp [W] at hb
    nlinarith

/-- Canonical potential on an open convex interval; no endpoint integrability is assumed. -/
theorem strongPotential_integral {D : Set ℝ} {g : ℝ → ℝ} {μ z : ℝ}
    (hD : Convex ℝ D) (ho : IsOpen D) (hz : z ∈ D)
    (hc : ContinuousOn g D) (hm : MonotoneOn (fun x => g x-μ*x) D) :
    StrongPotential D (fun x => ∫ w in z..x, g w) g μ := by
  apply strongPotential_of_hasDerivAt hD _ hm
  intro x hx
  have hsub : Set.uIcc z x ⊆ D := hD.ordConnected.uIcc_subset hz hx
  have hi : IntervalIntegrable g MeasureTheory.volume z x := (hc.mono hsub).intervalIntegrable
  have hca : ContinuousAt g x := hc.continuousAt (ho.mem_nhds hx)
  exact intervalIntegral.integral_hasDerivAt_right hi
    (ContinuousOn.stronglyMeasurableAtFilter ho hc x hx) hca

end
end BDRS
