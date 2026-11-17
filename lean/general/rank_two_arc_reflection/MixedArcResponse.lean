import ChordFiniteCalculus
import MonotoneRangeInverse

namespace BDRS.RankTwoArc
open BDRS.GlobalArc Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 100000

/-- Intermediate response interface. The mixed finite physical rows prove every field. -/
structure Response where
  value : ℝ → ℝ
  chi : ℝ → ℝ
  correlationRate : ℝ
  upper : ℝ
  correlationRate_pos : 0<correlationRate
  correlationRate_lt_one : correlationRate<1
  chi_pos : ∀ {z : ℝ},0<z → z<1 → 0<chi z
  chi_bound : ∀ {z : ℝ},0<z → z<1 → chi z≤correlationRate
  value_bounds : ∀ {z : ℝ},0<z → z<1 → 0<value z ∧ value z≤upper
  value_derivative : ∀ {z : ℝ},0<z → z<1 →
    HasDerivAt value (-(chi z)/(z*(1-z))) z

namespace Response
variable {J : Type*} [Fintype J] [DecidableEq J]
variable (R : Response) (P : GlobalArc.Model J)

lemma correlationRate_bounds : 0<R.correlationRate ∧ R.correlationRate<1 :=
  ⟨R.correlationRate_pos,R.correlationRate_lt_one⟩

def diagonalW (w : ℝ) : ℝ :=R.value (P.meanW w)
def diagonalSlope (w : ℝ) : ℝ :=R.chi (P.meanW w)*P.meanOddsSlope w
def arcDiagonal (q : ℝ) : ℝ :=P.hilbertArc (R.diagonalW P (P.arcIso.symm q))
def arcSlope (q : ℝ) : ℝ :=
  P.speed (R.diagonalW P (P.arcIso.symm q))*R.diagonalSlope P (P.arcIso.symm q)/
    P.speed (P.arcIso.symm q)

lemma diagonalW_derivative (w : ℝ) :
    HasDerivAt (R.diagonalW P) (R.diagonalSlope P w) w :=by
  have hm:=P.meanW_bounds w
  have hmean : HasDerivAt P.meanW (-P.inputMagnitude w) w :=by
    convert P.meanW_derivative w using 1
    unfold GlobalArc.Model.inputMagnitude
    ring
  have hh:=(R.value_derivative hm.1 hm.2).comp w hmean
  convert hh using 1
  · rfl
  · change R.chi (P.meanW w)*P.meanOddsSlope w=
      (-(R.chi (P.meanW w))/(P.meanW w*(1-P.meanW w)))*(-P.inputMagnitude w)
    rw [P.inputMagnitude_endpoint]
    field_simp [ne_of_gt hm.1,ne_of_gt (sub_pos.2 hm.2)]
    <;>ring

lemma diagonalSlope_pos (w : ℝ) : 0<R.diagonalSlope P w :=
  mul_pos (R.chi_pos (P.meanW_bounds w).1 (P.meanW_bounds w).2) (P.meanOddsSlope_pos w)

lemma diagonalSlope_bound (w : ℝ) : R.diagonalSlope P w≤R.correlationRate :=by
  have hm:=P.meanW_bounds w
  have hden : 0<P.meanW w*(1-P.meanW w) :=mul_pos hm.1 (sub_pos.2 hm.2)
  have hh:=P.inputMagnitude_bound w
  rw [P.inputMagnitude_endpoint] at hh
  have hs : P.meanOddsSlope w≤1 :=by nlinarith
  exact (mul_le_of_le_one_right (R.chi_pos hm.1 hm.2).le hs).trans (R.chi_bound hm.1 hm.2)

lemma diagonalW_continuous : Continuous (R.diagonalW P) :=
  continuous_iff_continuousAt.2 (fun w=>(R.diagonalW_derivative P w).continuousAt)

lemma diagonalW_global_bounds (w : ℝ) : 0<R.diagonalW P w ∧ R.diagonalW P w≤R.upper :=
  R.value_bounds (P.meanW_bounds w).1 (P.meanW_bounds w).2

lemma arcDiagonal_derivative (q : ℝ) :
    HasDerivAt (R.arcDiagonal P) (R.arcSlope P q) q :=by
  have hh:=(P.hilbertArc_derivative (R.diagonalW P (P.arcIso.symm q))).comp q
    ((R.diagonalW_derivative P (P.arcIso.symm q)).comp q (P.arcIso_inverse_derivative q))
  convert hh using 1
  · rfl
  · unfold arcSlope
    ring

lemma arcSlope_pos (q : ℝ) : 0<R.arcSlope P q :=
  div_pos (mul_pos (P.speed_pos _) (R.diagonalSlope_pos P _)) (P.speed_pos _)

lemma actual_diagonal_kernel_bound (q : ℝ) :
    R.arcSlope P q*P.tangentKernel q (R.arcDiagonal P q)≤R.correlationRate :=by
  let w:=P.arcIso.symm q
  let s:=R.diagonalW P w
  have hp:=P.endpointMean_bounds w
  have hden : 0<P.endpointMean w*(1-P.endpointMean w) :=mul_pos hp.1 (sub_pos.2 hp.2)
  have hc:=R.chi_pos (P.meanW_bounds w).1 (P.meanW_bounds w).2
  have hv : (P.speed w)^2=P.varianceW w :=Real.sq_sqrt (P.varianceW_pos w).le
  have he : R.arcSlope P q*P.tangentKernel q (R.arcDiagonal P q)=
      R.chi (P.meanW w)*P.endpointCov w s/(P.endpointMean w*(1-P.endpointMean w)) :=by
    rw [P.tangentKernel_correlation]
    have hi : P.arcIso.symm (R.arcDiagonal P q)=s :=P.arcIso.symm_apply_apply _
    rw [hi]
    unfold arcSlope diagonalSlope
    rw [P.meanOddsSlope_endpoint_identity]
    unfold GlobalArc.Model.correlation
    dsimp only [w,s] at *
    field_simp [ne_of_gt (P.speed_pos (P.arcIso.symm q)),
      ne_of_gt (P.speed_pos (R.diagonalW P (P.arcIso.symm q))),
      ne_of_gt hp.1,ne_of_gt (sub_pos.2 hp.2)]
    rw [←hv]
  rw [he]
  have hb:=P.endpointCov_probability_bound w s
  calc
    R.chi (P.meanW w)*P.endpointCov w s/(P.endpointMean w*(1-P.endpointMean w))≤R.chi (P.meanW w) :=by
      apply (div_le_iff₀ hden).2
      nlinarith [mul_le_mul_of_nonneg_left hb hc.le]
    _≤R.correlationRate :=R.chi_bound (P.meanW_bounds w).1 (P.meanW_bounds w).2

lemma diagonalW_restoring_strictMono : StrictMono (fun w=>w-R.diagonalW P w) :=by
  apply strictMono_of_hasDerivAt_pos (fun w=>(hasDerivAt_id w).sub (R.diagonalW_derivative P w))
  intro w
  linarith [R.diagonalSlope_bound P w,R.correlationRate_lt_one]

lemma diagonalW_fixed_exists : ∃ w,R.diagonalW P w=w :=by
  let f:=fun w=>w-R.diagonalW P w
  have hc : Continuous f:=continuous_id.sub (R.diagonalW_continuous P)
  have hl : f 0≤0 :=by dsimp [f];linarith [(R.diagonalW_global_bounds P 0).1]
  have hh : 0≤f (R.upper+1) :=by dsimp [f];linarith [(R.diagonalW_global_bounds P (R.upper+1)).2]
  obtain ⟨w,hw⟩:=intermediate_value_univ 0 (R.upper+1) hc ⟨hl,hh⟩
  exact ⟨w,by dsimp [f] at hw;linarith⟩

def implicitStarW : ℝ:=Classical.choose (R.diagonalW_fixed_exists P)
def implicitStar : ℝ:=P.hilbertArc (R.implicitStarW P)

lemma implicitStarW_fixed : R.diagonalW P (R.implicitStarW P)=R.implicitStarW P :=
  Classical.choose_spec (R.diagonalW_fixed_exists P)

lemma arcDiagonal_strictMono : StrictMono (R.arcDiagonal P) :=
  strictMono_of_hasDerivAt_pos (R.arcDiagonal_derivative P) (R.arcSlope_pos P)

lemma arcDiagonal_continuous : Continuous (R.arcDiagonal P) :=
  continuous_iff_continuousAt.2 (fun q=>(R.arcDiagonal_derivative P q).continuousAt)

lemma implicitStar_fixed : R.arcDiagonal P (R.implicitStar P)=R.implicitStar P :=by
  unfold arcDiagonal implicitStar
  change P.hilbertArc (R.diagonalW P (P.arcIso.symm (P.arcIso (R.implicitStarW P))))=_
  rw [P.arcIso.symm_apply_apply,R.implicitStarW_fixed]

lemma arcDiagonal_restoring_above {q : ℝ} (hq : R.implicitStar P<q) :
    R.implicitStar P<R.arcDiagonal P q ∧ R.arcDiagonal P q<q :=by
  constructor
  · simpa only [R.implicitStar_fixed] using R.arcDiagonal_strictMono P hq
  · have hw : R.implicitStarW P<P.arcIso.symm q :=by
      have hh:=P.arcIso.symm.strictMono hq
      simpa only [implicitStar,←GlobalArc.Model.arcIso_apply,P.arcIso.symm_apply_apply] using hh
    have hh:=R.diagonalW_restoring_strictMono P hw
    dsimp only at hh
    rw [R.implicitStarW_fixed] at hh
    have hb : R.diagonalW P (P.arcIso.symm q)<P.arcIso.symm q :=by linarith
    simpa only [arcDiagonal,P.arcIso.apply_symm_apply,GlobalArc.Model.arcIso_apply] using P.arcIso.strictMono hb

lemma arcDiagonal_restoring_below {q : ℝ} (hq : q<R.implicitStar P) :
    q<R.arcDiagonal P q ∧ R.arcDiagonal P q<R.implicitStar P :=by
  constructor
  · have hw : P.arcIso.symm q<R.implicitStarW P :=by
      have hh:=P.arcIso.symm.strictMono hq
      simpa only [implicitStar,←GlobalArc.Model.arcIso_apply,P.arcIso.symm_apply_apply] using hh
    have hh:=R.diagonalW_restoring_strictMono P hw
    dsimp only at hh
    rw [R.implicitStarW_fixed] at hh
    have hb : P.arcIso.symm q<R.diagonalW P (P.arcIso.symm q) :=by linarith
    simpa only [arcDiagonal,P.arcIso.apply_symm_apply,GlobalArc.Model.arcIso_apply] using P.arcIso.strictMono hb
  · simpa only [R.implicitStar_fixed] using R.arcDiagonal_strictMono P hq

def implicitInterval : Set ℝ:=range (R.arcDiagonal P)
def implicitInverse : ℝ → ℝ:=increasingInverse (R.arcDiagonal_strictMono P) (R.arcDiagonal_continuous P)
def implicitForce (q : ℝ) : ℝ:=R.implicitInverse P q-q
def implicitPair (q r : ℝ) : ℝ:=R.arcDiagonal P (P.reflection q r)

lemma implicitInterval_open : IsOpen (R.implicitInterval P) :=
  increasing_range_open (R.arcDiagonal_strictMono P) (R.arcDiagonal_continuous P)
lemma implicitInterval_ordConnected : OrdConnected (R.implicitInterval P) :=
  increasing_range_ordConnected (R.arcDiagonal_continuous P)
lemma implicitStar_mem : R.implicitStar P∈R.implicitInterval P :=⟨R.implicitStar P,R.implicitStar_fixed P⟩
lemma implicitInverse_apply (q : ℝ) : R.implicitInverse P (R.arcDiagonal P q)=q :=
  increasingInverse_apply (R.arcDiagonal_strictMono P) (R.arcDiagonal_continuous P) q
lemma apply_implicitInverse {q : ℝ} (hq : q∈R.implicitInterval P) :
    R.arcDiagonal P (R.implicitInverse P q)=q :=
  apply_increasingInverse (R.arcDiagonal_strictMono P) (R.arcDiagonal_continuous P) hq
lemma implicitForce_pos {q : ℝ} (hq : q∈R.implicitInterval P) (hz : R.implicitStar P<q) :
    0<R.implicitForce P q :=by
  have hd:=(R.arcDiagonal_restoring_above P hz).2
  have hh : q<R.implicitInverse P q :=(R.arcDiagonal_strictMono P).lt_iff_lt.1 (by
    rw [R.apply_implicitInverse P hq];exact hd)
  exact sub_pos.2 hh
lemma implicitForce_neg {q : ℝ} (hq : q∈R.implicitInterval P) (hz : q<R.implicitStar P) :
    R.implicitForce P q<0 :=by
  have hd:=(R.arcDiagonal_restoring_below P hz).1
  have hh : R.implicitInverse P q<q :=(R.arcDiagonal_strictMono P).lt_iff_lt.1 (by
    rw [R.apply_implicitInverse P hq];exact hd)
  exact sub_neg.2 hh
@[simp] lemma implicitPair_self (q : ℝ) : R.implicitPair P q q=R.arcDiagonal P q :=by
  simp [implicitPair]

lemma pairOutput_factorization (q r : ℝ) :
    P.hilbertArc (R.value (P.rawMean (P.arcPoint q) (P.arcPoint r)))=R.implicitPair P q r :=by
  let z:=P.matched (P.arcPoint q) (P.arcPoint r)
  have hz : -1<z :=P.matched_domain _ _
  have hi : P.arcIso.symm (P.reflection q r)=Real.log (1+z) :=P.arcIso.symm_apply_apply _
  have he : Real.exp (Real.log (1+z))-1=z :=by
    rw [Real.exp_log (by linarith : 0<1+z)]
    ring
  have hm : P.meanW (Real.log (1+z))=P.rawMean (P.arcPoint q) (P.arcPoint r) :=by
    unfold GlobalArc.Model.meanW
    rw [he]
    exact P.matched_match (P.arcPoint_domain q) (P.arcPoint_domain r)
  unfold implicitPair arcDiagonal
  rw [hi]
  unfold diagonalW
  rw [hm]

#print axioms actual_diagonal_kernel_bound
#print axioms implicitStar_fixed
#print axioms arcDiagonal_restoring_above
end Response
end
end BDRS.RankTwoArc
