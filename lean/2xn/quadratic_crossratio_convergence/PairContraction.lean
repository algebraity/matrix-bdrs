import PhysicalRectangle
import QuadraticRectangle
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace BDRS.TwoRow.Quadratic
open Set
noncomputable section
set_option maxHeartbeats 0

/-- Independent one-coordinate secants, including equal or reversed endpoints. -/
lemma secant_coefficient {f df : ℝ → ℝ} {lo hi : ℝ}
    (hder : ∀ t,HasDerivAt f (df t) t) (hb : ∀ t,lo≤df t ∧ df t≤hi)
    (a b : ℝ) : ∃ d : ℝ,lo≤d ∧ d≤hi ∧ f a-f b=d*(a-b) := by
  have hcont : Continuous f := continuous_iff_continuousAt.2 (fun t => (hder t).continuousAt)
  rcases lt_trichotomy a b with hab | hab | hab
  · obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope f df hab hcont.continuousOn
      (fun t _ => hder t)
    refine ⟨df t,(hb t).1,(hb t).2,?_⟩
    have hh := (eq_div_iff (ne_of_gt (sub_pos.2 hab))).1 he
    nlinarith
  · refine ⟨df a,(hb a).1,(hb a).2,?_⟩
    rw [hab]
    ring
  · obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope f df hab hcont.continuousOn
      (fun t _ => hder t)
    refine ⟨df t,(hb t).1,(hb t).2,?_⟩
    exact ((eq_div_iff (ne_of_gt (sub_pos.2 hab))).1 he).symm

variable {J : Type*} [Fintype J] [Nonempty J]

/-- Global finite-difference contraction of the SAME actual log pair map. -/
theorem pair_energy_contraction {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j) (t u s v : ℝ) :
    energy (logMap k c rho t u-logMap k c rho s v) (t-s)≤
      (99/100:ℝ)*energy (t-s) (u-v) := by
  have hcur : ∀ w,0≤alpha k c (Real.exp w) (Real.exp u) ∧
      alpha k c (Real.exp w) (Real.exp u)≤(23/25:ℝ) :=
    fun w => (coefficient_rectangle hk hc (Real.exp_pos w) (Real.exp_pos u) hspread).1
  obtain ⟨a,ha0,ha1,he1⟩ := secant_coefficient
    (fun w => logMap_current_derivative hk hc hrho w u) hcur t s
  have hlag : ∀ w,-(23/50:ℝ)≤-beta k c (Real.exp s) (Real.exp w) ∧
      -beta k c (Real.exp s) (Real.exp w)≤0 := by
    intro w
    have hh := (coefficient_rectangle hk hc (Real.exp_pos s) (Real.exp_pos w) hspread).2
    constructor <;> linarith [hh.1,hh.2]
  obtain ⟨b,hb0,hb1,he2⟩ := secant_coefficient
    (fun w => logMap_lag_derivative hk hc hrho s w) hlag u v
  have he : logMap k c rho t u-logMap k c rho s v=a*(t-s)-(-b)*(u-v) := by
    calc
      _ = (logMap k c rho t u-logMap k c rho s u)+
          (logMap k c rho s u-logMap k c rho s v) := by ring
      _ = a*(t-s)+b*(u-v) := by rw [he1,he2]
      _ = _ := by ring
  rw [he]
  exact rectangle_energy_contraction ha0 ha1 (by linarith) (by linarith) (t-s) (u-v)

#print axioms secant_coefficient
#print axioms pair_energy_contraction
end
end BDRS.TwoRow.Quadratic
