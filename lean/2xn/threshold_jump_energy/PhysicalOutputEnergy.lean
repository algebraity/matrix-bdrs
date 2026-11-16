import PullbackOutputPotential
import OriginalOutputGap

namespace BDRS.TwoRow.OutputEnergy
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.ForcedOutput Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def diagonal (k c : J → ℝ) (rho t : ℝ) : ℝ := logMap k c rho t t
def physicalSlope (k c : J → ℝ) (t : ℝ) : ℝ :=
  BDRS.TwoColumn.slope c (fun j => 1/k j) (Real.exp t)

lemma diagonal_log {k c : J → ℝ} {rho x : ℝ} (hx : 0<x) :
    diagonal k c rho (Real.log x)=Real.log (scalarMap k c rho x x) := by
  simp only [diagonal,logMap,Real.exp_log hx]

lemma diagonal_eq_sigma {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t : ℝ) :
    diagonal k c rho t=BDRS.TwoColumn.sigma c (fun j => 1/k j) rho t := by
  simpa only [diagonal,logMap,Real.log_exp] using
    (log_scalarMap_diagonal hk hc hrho (Real.exp_pos t))

lemma diagonal_derivative {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t : ℝ) :
    HasDerivAt (diagonal k c rho) (physicalSlope k c t) t := by
  have heq : diagonal k c rho=BDRS.TwoColumn.sigma c (fun j => 1/k j) rho :=
    funext (diagonal_eq_sigma hk hc hrho)
  rw [heq]
  exact BDRS.TwoColumn.sigma_derivative hc (fun j => one_div_pos.2 (hk j))

lemma physicalSlope_continuous {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) : Continuous (physicalSlope k c) := by
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j,0<u j := fun j => one_div_pos.2 (hk j)
  have h1 : Continuous (fun t => BDRS.TwoColumn.H1 c u (Real.exp t)) := by
    unfold BDRS.TwoColumn.H1
    apply continuous_finsetSum
    intro j _
    exact continuous_const.div (continuous_exp.add continuous_const)
      (fun t => ne_of_gt (add_pos (Real.exp_pos t) (hu j)))
  have h2 : Continuous (fun t => BDRS.TwoColumn.H2 c u (Real.exp t)) := by
    unfold BDRS.TwoColumn.H2
    apply continuous_finsetSum
    intro j _
    exact continuous_const.div (continuous_exp.add continuous_const)
      (fun t => ne_of_gt (add_pos (Real.exp_pos t) (hu j)))
  have hA : Continuous (fun t => BDRS.TwoColumn.A2 c u (Real.exp t)) := by
    unfold BDRS.TwoColumn.A2
    apply continuous_finsetSum
    intro j _
    exact continuous_const.div ((continuous_exp.add continuous_const).pow 2)
      (fun t => pow_ne_zero 2 (ne_of_gt (add_pos (Real.exp_pos t) (hu j))))
  exact (continuous_exp.mul ((continuous_const.mul hA).sub (h1.pow 2))).div (h1.mul h2)
    (fun t => mul_ne_zero
      (ne_of_gt (BDRS.TwoColumn.H1_pos hc hu (Real.exp_pos t)))
      (ne_of_gt (BDRS.TwoColumn.H2_pos hc hu (Real.exp_pos t))))

lemma physicalSlope_nonneg {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (t : ℝ) : 0≤physicalSlope k c t := by
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j,0<u j := fun j => one_div_pos.2 (hk j)
  have hv := BDRS.TwoColumn.variance_nonneg (a:=fun j => 1/(Real.exp t+u j)) hc
  have hnum : 0≤BDRS.TwoColumn.mass c*BDRS.TwoColumn.A2 c u (Real.exp t)-
      (BDRS.TwoColumn.H1 c u (Real.exp t))^2 := by
    simpa [BDRS.TwoColumn.A2,BDRS.TwoColumn.H1,div_pow,one_pow,mul_div_assoc,div_eq_mul_inv] using hv
  exact div_nonneg (mul_nonneg (Real.exp_pos t).le hnum)
    (mul_pos (BDRS.TwoColumn.H1_pos hc hu (Real.exp_pos t))
      (BDRS.TwoColumn.H2_pos hc hu (Real.exp_pos t))).le

/-- The actual diagonal has a strict global slope gap for every positive finite kernel.
The zero-variance case is included without division by that variance. -/
theorem physical_diagonal_slope_gap {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) :
    ∃ b : ℝ,0<b ∧ b<1 ∧ ∀ t,physicalSlope k c t≤b := by
  classical
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j,0<u j := fun j => one_div_pos.2 (hk j)
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ u Finset.univ_nonempty
  obtain ⟨j,_,hmax⟩ := Finset.exists_max_image Finset.univ u Finset.univ_nonempty
  have hlo : ∀ l,u i≤u l := fun l => hmin l (Finset.mem_univ _)
  have hhi : ∀ l,u l≤u j := fun l => hmax l (Finset.mem_univ _)
  have hratio : 0<u i/u j := div_pos (hu i) (hu j)
  have hratiob : u i/u j≤1 := (div_le_one (hu j)).2 (hlo j)
  refine ⟨1-(u i/u j)/2,by linarith,by linarith,?_⟩
  intro t
  have hh := BDRS.TwoColumn.slope_upper hc hu (Real.exp_pos t) (hu i) (hu j) hlo hhi
  change BDRS.TwoColumn.slope c u (Real.exp t)≤_
  linarith

/-- The SAME physical scalar map converges under vanishing actual OUTPUT defects.
The hypothesis is not asserted for every actual history. -/
theorem scalar_converges_of_vanishing_output_defect {k c : J → ℝ} {rho s : ℝ} {x : ℕ → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hs : 0<s) (hfix : scalarMap k c rho s s=s) (hx : ∀ n,0<x n)
    (hrec : ∀ n,x (n+2)=scalarMap k c rho (x (n+1)) (x n))
    (hdelta : Tendsto (fun n => Real.log (x (n+2))-
      2*Real.log (scalarMap k c rho (x (n+1)) (x (n+1)))+
      Real.log (scalarMap k c rho (x n) (x n))) atTop (𝓝 0)) :
    Tendsto x atTop (𝓝 s) := by
  obtain ⟨b,hb0,hb1,hmub⟩ := physical_diagonal_slope_gap hk hc
  let delta : ℕ → ℝ := fun n => Real.log (x (n+2))-
    2*Real.log (scalarMap k c rho (x (n+1)) (x (n+1)))+
    Real.log (scalarMap k c rho (x n) (x n))
  have hsigma : diagonal k c rho (Real.log s)=Real.log s := by rw [diagonal_log hs,hfix]
  have hr : ∀ n,Real.log (x (n+2))=
      2*diagonal k c rho (Real.log (x (n+1)))-diagonal k c rho (Real.log (x n))+delta n := by
    intro n
    rw [diagonal_log (hx _),diagonal_log (hx _)]
    dsimp only [delta]
    ring
  have ht := converges_of_vanishing_forcing hb0 hb1 (physicalSlope_continuous hk hc)
    (physicalSlope_nonneg hk hc) hmub (diagonal_derivative hk hc hrho) hsigma hr hdelta
  have he := Real.continuous_exp.tendsto (Real.log s) |>.comp ht
  have hfun : (fun n => Real.exp (Real.log (x n)))=x := funext (fun n => Real.exp_log (hx n))
  simpa only [Function.comp_def,hfun,Real.exp_log hs] using he

#print axioms diagonal_derivative
#print axioms physical_diagonal_slope_gap
#print axioms scalar_converges_of_vanishing_output_defect
end
end BDRS.TwoRow.OutputEnergy
