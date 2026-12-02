import ComplementParameters
import ScalarBridge
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace BDRS.SymmetricComplement
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 700000

def mobiusSigma (A B D E t : ℝ) : ℝ :=
  Real.log ((A+B*Real.exp t)/(D+E*Real.exp t))

lemma mobiusSigma_hasDerivAt {A B D E : ℝ} (hA : 0<A) (hB : 0<B)
    (hD : 0<D) (hE : 0<E) (t : ℝ) :
    HasDerivAt (mobiusSigma A B D E)
      ((B*D-A*E)*Real.exp t/((A+B*Real.exp t)*(D+E*Real.exp t))) t := by
  have he := Real.hasDerivAt_exp t
  have hn : 0<A+B*Real.exp t := by positivity
  have hd : 0<D+E*Real.exp t := by positivity
  have hnum := (he.const_mul B).const_add A
  have hden := (he.const_mul E).const_add D
  have hh := (hnum.div hden (ne_of_gt hd)).log (ne_of_gt (div_pos hn hd))
  convert hh using 1 <;> try rfl
  change (B*D-A*E)*Real.exp t/((A+B*Real.exp t)*(D+E*Real.exp t))=
    ((B*Real.exp t*(D+E*Real.exp t)-(A+B*Real.exp t)*(E*Real.exp t))/
      (D+E*Real.exp t)^2)/((A+B*Real.exp t)/(D+E*Real.exp t))
  field_simp [ne_of_gt hn,ne_of_gt hd]
  <;> ring

/-- Full frozen scalar convergence API, with ALL analytic hypotheses derived
from positive literal Mobius coefficients and the fixed value zero. -/
theorem mobius_scalar_orbit_converges {A B D E : ℝ} {x : ℕ → ℝ}
    (hA : 0<A) (hB : 0<B) (hD : 0<D) (hE : 0<E)
    (hdet : 0<B*D-A*E) (hbalance : A+B=D+E)
    (hrec : ∀ n,x (n+2)=mobiusSigma A B D E (2*x (n+1)-x n)) :
    Tendsto x atTop (𝓝 0) := by
  let k : ℝ := (B*D-A*E)/(B*D+A*E)
  have hkden : 0<B*D+A*E := by positivity
  have hk0 : 0<k := div_pos hdet hkden
  have hk1 : k<1 := by
    apply (div_lt_one hkden).2
    nlinarith [mul_pos hA hE]
  have hc : Continuous (mobiusSigma A B D E) :=
    continuous_iff_continuousAt.2 (fun t => (mobiusSigma_hasDerivAt hA hB hD hE t).continuousAt)
  have hdpos (t : ℝ) :
      0<(B*D-A*E)*Real.exp t/((A+B*Real.exp t)*(D+E*Real.exp t)) := by
    positivity
  have hm : StrictMono (mobiusSigma A B D E) :=
    strictMono_of_hasDerivAt_pos (mobiusSigma_hasDerivAt hA hB hD hE) hdpos
  have hderiv (t : ℝ) : deriv (mobiusSigma A B D E) t≤k := by
    rw [(mobiusSigma_hasDerivAt hA hB hD hE t).deriv]
    have hR := Real.exp_pos t
    have hden : (B*D+A*E)*Real.exp t≤(A+B*Real.exp t)*(D+E*Real.exp t) := by
      nlinarith [mul_pos hA hD,mul_nonneg (mul_nonneg hB.le hE.le) (sq_nonneg (Real.exp t))]
    calc
      (B*D-A*E)*Real.exp t/((A+B*Real.exp t)*(D+E*Real.exp t))
          ≤(B*D-A*E)*Real.exp t/((B*D+A*E)*Real.exp t) :=
        div_le_div_of_nonneg_left (mul_nonneg hdet.le hR.le) (mul_pos hkden hR) hden
      _ =k := by dsimp [k]; field_simp [ne_of_gt hkden,ne_of_gt hR]
  have hdiff : Differentiable ℝ (mobiusSigma A B D E) :=
    fun t => (mobiusSigma_hasDerivAt hA hB hD hE t).differentiableAt
  have hslope : ∀ u v,u≤v → mobiusSigma A B D E v-mobiusSigma A B D E u≤k*(v-u) :=
    fun u v huv => image_sub_le_mul_sub_of_deriv_le hdiff hderiv huv
  have hb (t : ℝ) : Real.log (A/D)≤mobiusSigma A B D E t ∧
      mobiusSigma A B D E t≤Real.log (B/E) := by
    have hR := Real.exp_pos t
    have hn : 0<A+B*Real.exp t := by positivity
    have hd : 0<D+E*Real.exp t := by positivity
    have hlo : A/D≤(A+B*Real.exp t)/(D+E*Real.exp t) := by
      apply (div_le_div_iff₀ hD hd).2
      nlinarith [mul_nonneg hdet.le hR.le]
    have hhi : (A+B*Real.exp t)/(D+E*Real.exp t)≤B/E := by
      apply (div_le_div_iff₀ hd hE).2
      nlinarith
    exact ⟨Real.log_le_log (div_pos hA hD) hlo,Real.log_le_log (div_pos hn hd) hhi⟩
  obtain ⟨t,ht,hl⟩ := BDRS.scalar_orbit_converges hc hm hk0 hk1 hslope hb hrec
  have hzero : mobiusSigma A B D E 0=0 := by
    unfold mobiusSigma
    simp only [Real.exp_zero,mul_one]
    rw [hbalance]
    exact Real.log_div_self _
  have ht0 : t=0 := by
    rcases le_total 0 t with h|h
    · have hh := hslope 0 t h
      rw [ht,hzero] at hh
      nlinarith
    · have hh := hslope t 0 h
      rw [ht,hzero] at hh
      nlinarith
  simpa only [ht0] using hl

def axisA (a : ℝ) : ℝ := 3+3*(1-a)
def axisB (a : ℝ) : ℝ := 1+(1-a)+(1-a)^2
def axisD (a : ℝ) : ℝ := 4+(1-a)+(1-a)^2
def axisE (a : ℝ) : ℝ := 3*(1-a)
def axisSigma (a : ℝ) : ℝ → ℝ := mobiusSigma (axisA a) (axisB a) (axisD a) (axisE a)

theorem axis_scalar_orbit_converges {a : ℝ} {x : ℕ → ℝ}
    (ha0 : 0<a) (ha1 : a<1)
    (hrec : ∀ n,x (n+2)=axisSigma a (2*x (n+1)-x n)) :
    Tendsto x atTop (𝓝 0) := by
  have hs : 0<1-a := by linarith
  apply mobius_scalar_orbit_converges (x:=x) (by dsimp [axisA]; positivity)
    (by dsimp [axisB]; positivity) (by dsimp [axisD]; positivity)
    (by dsimp [axisE]; positivity) ?_ ?_ hrec
  · have hid : axisB a*axisD a-axisA a*axisE a=a^2*(3-a)^2 := by
      dsimp [axisA,axisB,axisD,axisE]
      ring
    rw [hid]
    exact mul_pos (sq_pos_of_pos ha0) (sq_pos_of_pos (by linarith))
  · dsimp [axisA,axisB,axisD,axisE]
    ring

#print axioms axis_scalar_orbit_converges
end
end BDRS.SymmetricComplement
