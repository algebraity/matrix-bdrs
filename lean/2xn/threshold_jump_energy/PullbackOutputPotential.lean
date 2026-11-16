import ForcedOutputEnergy
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace BDRS.ForcedOutput
open Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

def primitive (sigma mu : ℝ → ℝ) (s t : ℝ) : ℝ :=
  ∫ r in s..t,mu r*(r-sigma r)

lemma primitive_derivative {sigma mu : ℝ → ℝ} (hmu : Continuous mu)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t) (s t : ℝ) :
    HasDerivAt (primitive sigma mu s) (mu t*(t-sigma t)) t := by
  have hc : Continuous sigma := continuous_iff_continuousAt.2 (fun t => (hsigma t).continuousAt)
  have hh : Continuous (fun r => mu r*(r-sigma r)) := hmu.mul (continuous_id.sub hc)
  exact (hh.integral_hasStrictDerivAt s t).hasDerivAt

/-- A global derivative bound constructs the pullback potential inequality directly.
No inverse diagonal and no positive lower derivative bound are assumed. -/
theorem pullback_of_derivatives {sigma mu V : ℝ → ℝ} {b m : ℝ}
    (hm : 0<m) (hmb : (1+m)*b=1)
    (hmu0 : ∀ t,0≤mu t) (hmub : ∀ t,mu t≤b)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t)
    (hV : ∀ t,HasDerivAt V (mu t*(t-sigma t)) t) :
    PullbackPotential sigma V (fun t => t-sigma t) m := by
  let adjusted : ℝ → ℝ := fun t => t-(1+m)*sigma t
  have had : ∀ t,HasDerivAt adjusted (1-(1+m)*mu t) t := by
    intro t
    exact (hasDerivAt_id t).sub ((hsigma t).const_mul (1+m))
  have hmono : Monotone adjusted := by
    apply monotone_of_hasDerivAt_nonneg had
    intro t
    change 0≤1-(1+m)*mu t
    have hh := mul_le_mul_of_nonneg_left (hmub t) (show 0≤1+m by linarith)
    rw [hmb] at hh
    linarith
  intro x y
  let H : ℝ → ℝ := fun r => V r-(y-sigma y)*sigma r-m/2*(sigma r-sigma y)^2
  have hH : ∀ r,HasDerivAt H (mu r*(adjusted r-adjusted y)) r := by
    intro r
    convert ((hV r).sub ((hsigma r).const_mul (y-sigma y))).sub
      ((((hsigma r).sub_const (sigma y)).pow 2).const_mul (m/2)) using 1 <;>
        dsimp only [adjusted] <;> norm_num <;> ring
  have hc : Continuous H := continuous_iff_continuousAt.2 (fun r => (hH r).continuousAt)
  have hd : Differentiable ℝ H := fun r => (hH r).differentiableAt
  have hleft : AntitoneOn H (Iic y) := by
    apply antitoneOn_of_deriv_nonpos (convex_Iic y) hc.continuousOn hd.differentiableOn
    intro r hr
    rw [(hH r).deriv]
    have hry : r≤y := Set.mem_Iic.mp ((interior_subset : interior (Iic y)⊆Iic y) hr)
    exact mul_nonpos_of_nonneg_of_nonpos (hmu0 r) (sub_nonpos.2 (hmono hry))
  have hright : MonotoneOn H (Ici y) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici y) hc.continuousOn hd.differentiableOn
    intro r hr
    rw [(hH r).deriv]
    have hyr : y≤r := Set.mem_Ici.mp ((interior_subset : interior (Ici y)⊆Ici y) hr)
    exact mul_nonneg (hmu0 r) (sub_nonneg.2 (hmono hyr))
  have hmin : H y≤H x := by
    rcases le_total x y with hxy | hyx
    · exact hleft hxy (le_refl y) hxy
    · exact hright (le_refl y) hyx hyx
  dsimp only [H] at hmin
  nlinarith

theorem primitive_pullback {sigma mu : ℝ → ℝ} {b m : ℝ} (s : ℝ)
    (hm : 0<m) (hmb : (1+m)*b=1) (hmu : Continuous mu)
    (hmu0 : ∀ t,0≤mu t) (hmub : ∀ t,mu t≤b)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t) :
    PullbackPotential sigma (primitive sigma mu s) (fun t => t-sigma t) m :=
  pullback_of_derivatives hm hmb hmu0 hmub hsigma (primitive_derivative hmu hsigma s)

/-- The state itself is controlled by the restoring residual, including flat diagonals. -/
theorem residual_controls_distance {sigma mu : ℝ → ℝ} {b s : ℝ}
    (hb1 : b<1) (hsigma : ∀ t,HasDerivAt sigma (mu t) t)
    (hmub : ∀ t,mu t≤b) (hfix : sigma s=s) (t : ℝ) :
    (1-b)*|t-s|≤|t-sigma t| := by
  have hd : Differentiable ℝ sigma := fun t => (hsigma t).differentiableAt
  have hsl : ∀ a c,a≤c → sigma c-sigma a≤b*(c-a) := by
    intro a c hac
    apply image_sub_le_mul_sub_of_deriv_le hd (fun r => ?_) hac
    rw [(hsigma r).deriv]
    exact hmub r
  rcases le_total t s with hts | hst
  · have hh := hsl t s hts
    rw [hfix] at hh
    rw [abs_of_nonpos (sub_nonpos.2 hts)]
    have ha := neg_le_abs (t-sigma t)
    nlinarith
  · have hh := hsl s t hst
    rw [hfix] at hh
    rw [abs_of_nonneg (sub_nonneg.2 hst)]
    have ha := le_abs_self (t-sigma t)
    nlinarith

/-- Complete inverse-free stability under vanishing output forcing. -/
theorem converges_of_vanishing_forcing {sigma mu : ℝ → ℝ} {b s : ℝ} {u delta : ℕ → ℝ}
    (hb0 : 0<b) (hb1 : b<1) (hmu : Continuous mu)
    (hmu0 : ∀ t,0≤mu t) (hmub : ∀ t,mu t≤b)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t) (hfix : sigma s=s)
    (hrec : ∀ n,u (n+2)=2*sigma (u (n+1))-sigma (u n)+delta n)
    (hdelta : Tendsto delta atTop (𝓝 0)) : Tendsto u atTop (𝓝 s) := by
  let m : ℝ := (1-b)/b
  have hm : 0<m := div_pos (sub_pos.2 hb1) hb0
  have hmb : (1+m)*b=1 := by dsimp [m]; field_simp [ne_of_gt hb0]; ring
  have hp := primitive_pullback s hm hmb hmu hmu0 hmub hsigma
  have hVs : primitive sigma mu s s=0 := by simp [primitive]
  have hfs : s-sigma s=0 := by rw [hfix]; ring
  have hr : ∀ n,u (n+2)-sigma (u (n+2))=
      delta n-(sigma (u (n+2))-2*sigma (u (n+1))+sigma (u n)) := by
    intro n
    have hh := hrec n
    linarith
  have hco : ∀ t,|t-s|≤(1/(1-b))*|t-sigma t| := by
    intro t
    have hh := residual_controls_distance hb1 hsigma hmub hfix t
    have hid : (1/(1-b))*|t-sigma t|=|t-sigma t|/(1-b) := by ring
    rw [hid]
    apply (le_div_iff₀ (sub_pos.2 hb1)).2
    simpa only [one_mul,mul_comm] using hh
  exact state_converges_of_forcing hm hp hVs hfs hr hdelta (by positivity) hco

#print axioms primitive_pullback
#print axioms converges_of_vanishing_forcing
end
end BDRS.ForcedOutput
