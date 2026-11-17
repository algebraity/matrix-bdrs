import CorrelationDiagonal
import MonotoneRangeInverse

namespace BDRS.GlobalArc
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

lemma diagonalW_global_bounds (w : ℝ) :
    0<P.diagonalW R w ∧ P.diagonalW R w≤R.response 0 :=by
  have hm:=P.meanW_bounds w
  have hphi:=R.phi_pos hm.1.le
  have harg : 0<1+R.phi (P.meanW w) :=by linarith
  have hden : R.a≤R.U (P.meanW w) :=by
    dsimp [RowParameters.U]
    exact le_add_of_nonneg_right (mul_nonneg R.width_pos.le hm.1.le)
  have hb : R.phi (P.meanW w)≤R.phi 0 :=by
    unfold RowParameters.phi
    simpa only [RowParameters.U,mul_zero,add_zero] using
      (div_le_div_of_nonneg_left (mul_pos R.width_pos R.rho_pos).le R.a_pos hden)
  constructor
  · exact Real.log_pos (by linarith)
  · exact Real.log_le_log harg (by linarith)

lemma diagonalW_restoring_strictMono : StrictMono (fun w=>w-P.diagonalW R w) :=by
  apply strictMono_of_hasDerivAt_pos
    (fun w=>(hasDerivAt_id w).sub (P.diagonalW_derivative R w))
  intro w
  have hh:=P.diagonalSlope_bound R w
  linarith [R.rate_bounds.2]

lemma diagonalW_fixed_exists : ∃ w,P.diagonalW R w=w :=by
  let f:=fun w=>w-P.diagonalW R w
  have hc : Continuous f :=continuous_id.sub (P.diagonalW_continuous R)
  have hl : f 0≤0 :=by dsimp [f];linarith [(P.diagonalW_global_bounds R 0).1]
  have hh : 0≤f (R.response 0+1) :=by
    dsimp [f]
    linarith [(P.diagonalW_global_bounds R (R.response 0+1)).2]
  obtain ⟨w,hw⟩:=intermediate_value_univ 0 (R.response 0+1) hc ⟨hl,hh⟩
  exact ⟨w,by dsimp [f] at hw;linarith⟩

def implicitStarW : ℝ :=Classical.choose (P.diagonalW_fixed_exists R)
def implicitStar : ℝ :=P.hilbertArc (P.implicitStarW R)

lemma implicitStarW_fixed : P.diagonalW R (P.implicitStarW R)=P.implicitStarW R :=
  Classical.choose_spec (P.diagonalW_fixed_exists R)

lemma arcDiagonal_strictMono : StrictMono (P.arcDiagonal R) :=
  strictMono_of_hasDerivAt_pos (P.arcDiagonal_derivative R) (P.arcSlope_pos R)

lemma arcDiagonal_continuous : Continuous (P.arcDiagonal R) :=
  continuous_iff_continuousAt.2 (fun q=>(P.arcDiagonal_derivative R q).continuousAt)

lemma implicitStar_fixed : P.arcDiagonal R (P.implicitStar R)=P.implicitStar R :=by
  unfold arcDiagonal implicitStar
  change P.hilbertArc (P.diagonalW R (P.arcIso.symm (P.arcIso (P.implicitStarW R))))=_
  rw [P.arcIso.symm_apply_apply,P.implicitStarW_fixed]

lemma arcDiagonal_restoring_above {q : ℝ} (hq : P.implicitStar R<q) :
    P.implicitStar R<P.arcDiagonal R q ∧ P.arcDiagonal R q<q :=by
  constructor
  · simpa only [P.implicitStar_fixed] using P.arcDiagonal_strictMono R hq
  · have hw : P.implicitStarW R<P.arcIso.symm q :=by
      have hh:=P.arcIso.symm.strictMono hq
      simpa only [implicitStar,←Model.arcIso_apply,P.arcIso.symm_apply_apply] using hh
    have hh:=P.diagonalW_restoring_strictMono R hw
    dsimp only at hh
    rw [P.implicitStarW_fixed] at hh
    have hb : P.diagonalW R (P.arcIso.symm q)<P.arcIso.symm q :=by linarith
    simpa only [arcDiagonal,P.arcIso.apply_symm_apply,Model.arcIso_apply] using P.arcIso.strictMono hb

lemma arcDiagonal_restoring_below {q : ℝ} (hq : q<P.implicitStar R) :
    q<P.arcDiagonal R q ∧ P.arcDiagonal R q<P.implicitStar R :=by
  constructor
  · have hw : P.arcIso.symm q<P.implicitStarW R :=by
      have hh:=P.arcIso.symm.strictMono hq
      simpa only [implicitStar,←Model.arcIso_apply,P.arcIso.symm_apply_apply] using hh
    have hh:=P.diagonalW_restoring_strictMono R hw
    dsimp only at hh
    rw [P.implicitStarW_fixed] at hh
    have hb : P.arcIso.symm q<P.diagonalW R (P.arcIso.symm q) :=by linarith
    simpa only [arcDiagonal,P.arcIso.apply_symm_apply,Model.arcIso_apply] using P.arcIso.strictMono hb
  · simpa only [P.implicitStar_fixed] using P.arcDiagonal_strictMono R hq

def implicitInterval : Set ℝ :=range (P.arcDiagonal R)
def implicitInverse : ℝ → ℝ :=
  increasingInverse (P.arcDiagonal_strictMono R) (P.arcDiagonal_continuous R)
def implicitForce (q : ℝ) : ℝ :=P.implicitInverse R q-q
def implicitPotential (q : ℝ) : ℝ :=∫ s in P.implicitStar R..q,P.implicitForce R s
def implicitEnergy (q r : ℝ) : ℝ :=P.implicitPotential R q+(q-r)^2/2

lemma implicitInterval_open : IsOpen (P.implicitInterval R) :=
  increasing_range_open (P.arcDiagonal_strictMono R) (P.arcDiagonal_continuous R)

lemma implicitInterval_ordConnected : OrdConnected (P.implicitInterval R) :=
  increasing_range_ordConnected (P.arcDiagonal_continuous R)

lemma implicitStar_mem : P.implicitStar R∈P.implicitInterval R :=
  ⟨P.implicitStar R,P.implicitStar_fixed R⟩

lemma implicitInverse_apply (q : ℝ) : P.implicitInverse R (P.arcDiagonal R q)=q :=
  increasingInverse_apply (P.arcDiagonal_strictMono R) (P.arcDiagonal_continuous R) q

lemma apply_implicitInverse {q : ℝ} (hq : q∈P.implicitInterval R) :
    P.arcDiagonal R (P.implicitInverse R q)=q :=
  apply_increasingInverse (P.arcDiagonal_strictMono R) (P.arcDiagonal_continuous R) hq

lemma implicitForce_continuousAt {q : ℝ} (hq : q∈P.implicitInterval R) :
    ContinuousAt (P.implicitForce R) q :=
  (increasingInverse_continuousAt (P.arcDiagonal_strictMono R)
    (P.arcDiagonal_continuous R) hq).sub continuousAt_id

lemma implicitForce_continuousOn : ContinuousOn (P.implicitForce R) (P.implicitInterval R) :=
  fun _ hq=>(P.implicitForce_continuousAt R hq).continuousWithinAt

lemma implicitPotential_derivative {q : ℝ} (hq : q∈P.implicitInterval R) :
    HasDerivAt (P.implicitPotential R) (P.implicitForce R q) q :=by
  have hsub : uIcc (P.implicitStar R) q⊆P.implicitInterval R :=
    (P.implicitInterval_ordConnected R).uIcc_subset (P.implicitStar_mem R) hq
  have hi : IntervalIntegrable (P.implicitForce R) MeasureTheory.volume (P.implicitStar R) q :=
    ((P.implicitForce_continuousOn R).mono hsub).intervalIntegrable
  exact intervalIntegral.integral_hasDerivAt_right hi
    ((P.implicitForce_continuousOn R).stronglyMeasurableAtFilter
      (P.implicitInterval_open R) q hq) (P.implicitForce_continuousAt R hq)

lemma implicitForce_at_output (q : ℝ) :
    P.implicitForce R (P.arcDiagonal R q)=q-P.arcDiagonal R q :=by
  unfold implicitForce
  rw [P.implicitInverse_apply]

lemma implicitForce_pos {q : ℝ} (hq : q∈P.implicitInterval R) (hz : P.implicitStar R<q) :
    0<P.implicitForce R q :=by
  have hd:=(P.arcDiagonal_restoring_above R hz).2
  have hh : q<P.implicitInverse R q :=(P.arcDiagonal_strictMono R).lt_iff_lt.1 (by
    rw [P.apply_implicitInverse R hq]
    exact hd)
  exact sub_pos.2 hh

lemma implicitForce_neg {q : ℝ} (hq : q∈P.implicitInterval R) (hz : q<P.implicitStar R) :
    P.implicitForce R q<0 :=by
  have hd:=(P.arcDiagonal_restoring_below R hz).1
  have hh : P.implicitInverse R q<q :=(P.arcDiagonal_strictMono R).lt_iff_lt.1 (by
    rw [P.apply_implicitInverse R hq]
    exact hd)
  exact sub_neg.2 hh

@[simp] lemma implicitPotential_star : P.implicitPotential R (P.implicitStar R)=0 :=by
  simp [implicitPotential]

lemma implicitPotential_pos {q : ℝ} (hq : q∈P.implicitInterval R) (hne : q≠P.implicitStar R) :
    0<P.implicitPotential R q :=by
  have hc : ContinuousOn (P.implicitPotential R) (P.implicitInterval R) :=
    fun x hx=>(P.implicitPotential_derivative R hx).continuousAt.continuousWithinAt
  rcases lt_or_gt_of_ne hne with hqz|hzq
  · have hsub : Icc q (P.implicitStar R)⊆P.implicitInterval R :=
      (P.implicitInterval_ordConnected R).out hq (P.implicitStar_mem R)
    have hm : StrictAntiOn (P.implicitPotential R) (Icc q (P.implicitStar R)) :=by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (hc.mono hsub)
      intro x hx
      have hx' : x∈Ioo q (P.implicitStar R) :=by simpa using hx
      rw [(P.implicitPotential_derivative R (hsub ⟨hx'.1.le,hx'.2.le⟩)).deriv]
      exact P.implicitForce_neg R (hsub ⟨hx'.1.le,hx'.2.le⟩) hx'.2
    have hh:=hm (left_mem_Icc.2 hqz.le) (right_mem_Icc.2 hqz.le) hqz
    simpa only [P.implicitPotential_star] using hh
  · have hsub : Icc (P.implicitStar R) q⊆P.implicitInterval R :=
      (P.implicitInterval_ordConnected R).out (P.implicitStar_mem R) hq
    have hm : StrictMonoOn (P.implicitPotential R) (Icc (P.implicitStar R) q) :=by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (hc.mono hsub)
      intro x hx
      have hx' : x∈Ioo (P.implicitStar R) q :=by simpa using hx
      rw [(P.implicitPotential_derivative R (hsub ⟨hx'.1.le,hx'.2.le⟩)).deriv]
      exact P.implicitForce_pos R (hsub ⟨hx'.1.le,hx'.2.le⟩) hx'.1
    have hh:=hm (left_mem_Icc.2 hzq.le) (right_mem_Icc.2 hzq.le) hzq
    simpa only [P.implicitPotential_star] using hh

lemma implicitPotential_nonneg {q : ℝ} (hq : q∈P.implicitInterval R) :
    0≤P.implicitPotential R q :=by
  by_cases he : q=P.implicitStar R
  · rw [he,P.implicitPotential_star]
  · exact (P.implicitPotential_pos R hq he).le

#print axioms implicitStar_fixed
#print axioms arcDiagonal_restoring_above
#print axioms implicitPotential_derivative
#print axioms implicitPotential_pos
end Model
end
end BDRS.GlobalArc
