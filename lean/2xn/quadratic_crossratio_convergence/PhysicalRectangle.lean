import PhysicalWeights

namespace BDRS.TwoRow.Quadratic
open BDRS.TwoRow BDRS.TwoRow.Reciprocal
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def logMap (k c : J → ℝ) (rho t u : ℝ) : ℝ :=
  Real.log (scalarMap k c rho (Real.exp t) (Real.exp u))

def alpha (k c : J → ℝ) (x y : ℝ) : ℝ := 2*meanGap k c x y x
def beta (k c : J → ℝ) (x y : ℝ) : ℝ := meanGap k c x y y

theorem coefficient_rectangle {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j) :
    (0≤alpha k c x y ∧ alpha k c x y≤(23/25:ℝ)) ∧
      (0≤beta k c x y ∧ beta k c x y≤(23/50:ℝ)) := by
  have hxbound := meanGap_upper hk hc hx hy hx hspread
  have hybound := meanGap_upper hk hc hx hy hy hspread
  have hx0 := meanGap_current_nonneg hk hc hx hy
  have hy0 := meanGap_lag_nonneg hk hc hx hy
  dsimp only [alpha,beta]
  constructor <;> constructor <;> nlinarith

/-- The current coefficient is the literal current partial of the same log map. -/
theorem logMap_current_derivative {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t u : ℝ) :
    HasDerivAt (fun s => logMap k c rho s u)
      (alpha k c (Real.exp t) (Real.exp u)) t := by
  have hx := Real.exp_pos t
  have hy := Real.exp_pos u
  have hF := scalarMap_pos hk hc hrho hx hy
  have hN := numerator_pos hk hc hx hy
  have hD := denominator_pos hk hc hx hy
  have hh := ((scalarMap_current_derivative hk hc hx hy).comp t
    (Real.hasDerivAt_exp t)).log (ne_of_gt hF)
  simp only [Function.comp_apply] at hh
  convert hh using 1
  · rfl
  · rw [alpha,current_gap_identity hk hc hx hy]
    unfold currentSlope scalarMap
    field_simp [ne_of_gt hrho,ne_of_gt hN,ne_of_gt hD]
    <;> ring

lemma scalarMap_lag_derivative {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    HasDerivAt (fun v => scalarMap k c rho x v)
      (-rho*(moment0 k c x*moment2 k c x-(moment1 k c x)^2)/
        (denominator k c x y)^2) y := by
  obtain ⟨hN,hD⟩ := lag_moment_relations k c x y
  have hDp := denominator_pos hk hc hx hy
  have hden : moment1 k c x+y*moment2 k c x≠0 := by
    rw [←hD]
    exact ne_of_gt hDp
  have hnum := (((hasDerivAt_id y).mul_const (moment1 k c x)).const_add
    (moment0 k c x)).const_mul rho
  have hder := hnum.div (((hasDerivAt_id y).mul_const (moment2 k c x)).const_add
    (moment1 k c x)) hden
  have hfun : (fun v => scalarMap k c rho x v)=
      (fun v => rho*(moment0 k c x+v*moment1 k c x)/
        (moment1 k c x+v*moment2 k c x)) := by
    funext v
    exact scalarMap_fraction k c rho x v
  rw [hfun]
  convert hder using 1
  · rfl
  · simp only [id_eq]
    rw [hD]
    ring

/-- The negative lag coefficient is the literal lag partial of the same log map. -/
theorem logMap_lag_derivative {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t u : ℝ) :
    HasDerivAt (fun v => logMap k c rho t v)
      (-beta k c (Real.exp t) (Real.exp u)) u := by
  have hx := Real.exp_pos t
  have hy := Real.exp_pos u
  have hF := scalarMap_pos hk hc hrho hx hy
  have hN := numerator_pos hk hc hx hy
  have hD := denominator_pos hk hc hx hy
  have hh := ((scalarMap_lag_derivative (rho:=rho) hk hc hx hy).comp u
    (Real.hasDerivAt_exp u)).log (ne_of_gt hF)
  simp only [Function.comp_apply] at hh
  convert hh using 1
  · rfl
  · rw [beta,lag_gap_identity hk hc hx hy]
    unfold scalarMap
    field_simp [ne_of_gt hrho,ne_of_gt hN,ne_of_gt hD]
    <;> ring

#print axioms coefficient_rectangle
#print axioms logMap_current_derivative
#print axioms logMap_lag_derivative
end
end BDRS.TwoRow.Quadratic
