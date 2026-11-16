import ActualElasticity
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.ODE.Gronwall

namespace BDRS.TwoRow.Elasticity
open BDRS.TwoRow BDRS.TwoRow.Bernoulli
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

theorem actual_damping_lipschitz {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (s t : ℝ) :
    |fraction k c (Real.exp t)-fraction k c (Real.exp s)|≤|t-s|/4 := by
  have hh := Convex.norm_image_sub_le_of_norm_deriv_le
    (s:=Set.univ) (f:=fun u => fraction k c (Real.exp u))
    (fun u hu => (actual_damping_derivative hk hc hcs u).differentiableAt)
    (fun u hu => by simpa only [Real.norm_eq_abs] using actual_damping_derivative_quarter hk hc hcs u)
    (convex_univ : Convex ℝ (Set.univ : Set ℝ))
    (Set.mem_univ s) (Set.mem_univ t)
  simpa only [Real.norm_eq_abs,div_eq_mul_inv,one_mul,mul_comm] using hh

theorem actual_diagonal_second_derivative {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (hrho : 0<rho) (t : ℝ) :
    HasDerivAt (deriv (diagonalLog k c rho)) (slope c (cell k (Real.exp t))) t := by
  have he : deriv (diagonalLog k c rho)=(fun u => fraction k c (Real.exp u)) := by
    funext u
    exact (diagonalLog_derivative hk hc hcs hrho).deriv
  rw [he]
  exact actual_damping_derivative hk hc hcs t

theorem actual_diagonal_curvature {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (hrho : 0<rho) (t : ℝ) :
    |deriv (deriv (diagonalLog k c rho)) t|≤fraction k c (Real.exp t)*(1-fraction k c (Real.exp t)) := by
  rw [(actual_diagonal_second_derivative hk hc hcs hrho t).deriv]
  rw [← actual_damping hk hc hcs (Real.exp_pos t)]
  exact slope_bound hc hcs (fun j => cell_bounds hk (Real.exp_pos t) j)

def eta (k c : J → ℝ) (t : ℝ) : ℝ :=
  fraction k c (Real.exp t)*(1-fraction k c (Real.exp t))

lemma eta_nonneg {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : 0≤eta k c t := by
  have hh := fraction_bounds hk hc hcs (Real.exp_pos t)
  exact mul_nonneg hh.1 (by linarith)

lemma eta_derivative {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) :
    HasDerivAt (eta k c)
      (slope c (cell k (Real.exp t))*(1-2*fraction k c (Real.exp t))) t := by
  have hd := actual_damping_derivative hk hc hcs t
  have hh := hd.mul ((hasDerivAt_const t (1:ℝ)).sub hd)
  convert hh using 1
  · funext u
    rfl
  · dsimp only [Pi.sub_apply]
    ring

lemma eta_derivative_bound {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : |deriv (eta k c) t|≤eta k c t := by
  have hmu := fraction_bounds hk hc hcs (Real.exp_pos t)
  have hfac : |1-2*fraction k c (Real.exp t)|≤1 := by
    apply abs_le.mpr
    constructor <;> linarith
  have hs : |slope c (cell k (Real.exp t))|≤eta k c t := by
    rw [eta,← actual_damping hk hc hcs (Real.exp_pos t)]
    exact slope_bound hc hcs (fun j => cell_bounds hk (Real.exp_pos t) j)
  rw [(eta_derivative hk hc hcs t).deriv,abs_mul]
  exact (mul_le_mul hs hfac (abs_nonneg _) (eta_nonneg hk hc hcs t)).trans_eq (mul_one _)

/-- Scalar differential comparison includes f=0 without dividing by f. -/
theorem nonnegative_relative_transport {f f' : ℝ → ℝ}
    (hf : ∀ t,HasDerivAt f (f' t) t) (hnn : ∀ t,0≤f t)
    (hbound : ∀ t,|f' t|≤f t) (s t : ℝ) : f t≤Real.exp |t-s| * f s := by
  let g : ℝ → ℝ := fun u => f (s+u*(t-s))
  let g' : ℝ → ℝ := fun u => f' (s+u*(t-s))*(t-s)
  have hg : ∀ u,HasDerivAt g (g' u) u := by
    intro u
    convert (hf (s+u*(t-s))).comp u
      (((hasDerivAt_id u).mul_const (t-s)).const_add s) using 1 <;>
      simp [g,g',Function.comp_def]
  have hgb : ∀ u,‖g' u‖≤|t-s| * ‖g u‖+0 := by
    intro u
    simp only [g,g',Real.norm_eq_abs,abs_mul,add_zero,abs_of_nonneg (hnn _)]
    exact (mul_le_mul_of_nonneg_right (hbound _) (abs_nonneg _)).trans_eq (mul_comm _ _)
  have hcont : ContinuousOn g (Set.Icc 0 1) :=
    (continuous_iff_continuousAt.mpr (fun u => (hg u).continuousAt)).continuousOn
  have hh := norm_le_gronwallBound_of_norm_deriv_right_le hcont
    (fun u hu => (hg u).hasDerivWithinAt) (le_refl ‖g 0‖)
    (fun u hu => hgb u) 1 (by norm_num : (1:ℝ)∈Set.Icc 0 1)
  have h0 : g 0=f s := by simp [g]
  have h1 : g 1=f t := by
    dsimp [g]
    congr 1
    ring
  rw [gronwallBound_ε0,h0,h1] at hh
  simpa only [sub_zero,mul_one,Real.norm_eq_abs,abs_of_nonneg (hnn t),
    abs_of_nonneg (hnn s),mul_comm] using hh

theorem actual_eta_transport {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (s t : ℝ) : eta k c t≤Real.exp |t-s| * eta k c s := by
  exact nonnegative_relative_transport (fun u => eta_derivative hk hc hcs u)
    (eta_nonneg hk hc hcs) (fun u => by
      rw [← (eta_derivative hk hc hcs u).deriv]
      exact eta_derivative_bound hk hc hcs u) s t

#print axioms actual_damping_lipschitz
#print axioms actual_diagonal_curvature
#print axioms actual_eta_transport
end
end BDRS.TwoRow.Elasticity
