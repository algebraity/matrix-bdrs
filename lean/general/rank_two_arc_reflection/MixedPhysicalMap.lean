import MixedRowResponse
import MixedProfile
import ChordScalarConvergence

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.ProjectiveReduction Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] [Nonempty I]
namespace Rows
variable (R : Rows I) (P : GlobalArc.Model J)

/-- Reuse ONLY the already checked positive chart algebra; rho=1 is not an output response. -/
def chartOnlyParameters : GlobalArc.RowParameters where
  low:=R.low
  width:=R.width
  rho:=1
  low_pos:=R.low_pos
  width_pos:=R.width_pos
  rho_pos:=by norm_num

def ratios (j : J) : ℝ:=R.low+R.width*P.beta j
def physicalArc (x : ℝ) : ℝ:=P.physicalArc R.chartOnlyParameters x
def physicalMean (x y : ℝ) : ℝ:=
  R.low+R.width*P.rawMean (P.physicalChart R.chartOnlyParameters x) (P.physicalChart R.chartOnlyParameters y)
def scalarMap (x y : ℝ) : ℝ:=R.phi (R.physicalMean P x y)

lemma ratios_pos (j : J) : 0<R.ratios P j :=
  add_pos_of_pos_of_nonneg R.low_pos (mul_nonneg R.width_pos.le (P.beta_nonneg j))

lemma physicalMean_bounds {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    R.low<R.physicalMean P x y ∧ R.physicalMean P x y<R.low+R.width :=by
  have hm:=P.rawMean_bounds (P.physicalChart_domain R.chartOnlyParameters hx)
    (P.physicalChart_domain R.chartOnlyParameters hy)
  unfold physicalMean
  constructor
  · nlinarith [mul_pos R.width_pos hm.1]
  · nlinarith [mul_pos R.width_pos (sub_pos.2 hm.2)]

lemma physicalMean_pos {x y : ℝ} (hx : 0<x) (hy : 0<y) : 0<R.physicalMean P x y :=
  R.low_pos.trans (R.physicalMean_bounds P hx hy).1
lemma scalarMap_pos {x y : ℝ} (hx : 0<x) (hy : 0<y) : 0<R.scalarMap P x y :=
  R.phi_pos (R.physicalMean_pos P hx hy)

lemma scalarMap_strict_bounds {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    R.phi (R.low+R.width)<R.scalarMap P x y ∧ R.scalarMap P x y<R.phi R.low :=by
  have hm:=R.physicalMean_bounds P hx hy
  have hp:=R.physicalMean_pos P hx hy
  exact ⟨R.phi_strictAnti hp (add_pos R.low_pos R.width_pos) hm.2,
    R.phi_strictAnti R.low_pos hp hm.1⟩

lemma physicalW_phi_mean {z : ℝ} (hz : 0<z) (hz1 : z<1) :
    P.physicalW R.chartOnlyParameters (R.phi (R.low+R.width*z))=R.response z :=by
  have hm : 0<R.low+R.width*z :=add_pos R.low_pos (mul_pos R.width_pos hz)
  have hp:=R.phi_pos hm
  rw [R.response_physical hz hz1]
  unfold GlobalArc.Model.physicalW GlobalArc.Model.physicalChart chartOnlyParameters
  congr 1
  field_simp [ne_of_gt (show 0<1+R.low*R.phi (R.low+R.width*z) by nlinarith [mul_pos R.low_pos hp])]
  <;>ring

/-- The literal mixed finite physical transition equals the SAME globally matched pair map. -/
theorem scalarMap_arc {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    R.physicalArc P (R.scalarMap P x y)=
      R.toResponse.implicitPair P (R.physicalArc P x) (R.physicalArc P y) :=by
  have hb:=P.rawMean_bounds (P.physicalChart_domain R.chartOnlyParameters hx)
    (P.physicalChart_domain R.chartOnlyParameters hy)
  have hh:=R.toResponse.pairOutput_factorization P (R.physicalArc P x) (R.physicalArc P y)
  have hpointx : P.arcPoint (R.physicalArc P x)=P.physicalChart R.chartOnlyParameters x :=
    P.physicalArc_arcPoint R.chartOnlyParameters hx
  have hpointy : P.arcPoint (R.physicalArc P y)=P.physicalChart R.chartOnlyParameters y :=
    P.physicalArc_arcPoint R.chartOnlyParameters hy
  rw [hpointx,hpointy] at hh
  rw [←hh]
  change P.hilbertArc (P.physicalW R.chartOnlyParameters (R.phi (R.physicalMean P x y)))=
    P.hilbertArc (R.response (P.rawMean (P.physicalChart R.chartOnlyParameters x)
      (P.physicalChart R.chartOnlyParameters y)))
  unfold physicalMean
  rw [R.physicalW_phi_mean P hb.1 hb.2]

lemma scalarMap_output_mem {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    R.physicalArc P (R.scalarMap P x y)∈R.toResponse.implicitInterval P :=by
  rw [R.scalarMap_arc P hx hy]
  exact ⟨P.reflection (R.physicalArc P x) (R.physicalArc P y),rfl⟩

/-- Cancellation of the common positive chart factor in the actual extrapolated profile. -/
lemma physicalMean_profile {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    R.columnMean (R.ratios P) (fun j=>(P.c j/(1+R.ratios P j*x))^2/
      (P.c j/(1+R.ratios P j*y)))=R.physicalMean P x y :=by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  let C:=R.chartOnlyParameters
  have hk : ∀ j,P.physicalRatios C j=R.ratios P j :=fun j=>rfl
  let A:=(1+C.low*x)^2/(1+C.low*y)
  have hA : A≠0 :=ne_of_gt (div_pos
    (sq_pos_of_pos (by nlinarith [mul_pos C.low_pos hx])) (by nlinarith [mul_pos C.low_pos hy]))
  have hN:=P.physical_N C hx hy
  have hD:=P.physical_kernel_denominator C hx hy
  have hn :=BDRS.TwoRow.numerator_pos (P.physicalRatios_pos C) P.c_pos hx hy
  have hw : (fun j=>(P.c j/(1+R.ratios P j*x))^2/(P.c j/(1+R.ratios P j*y)))=
      (fun j=>P.c j*(1+P.physicalRatios C j*y)/(1+P.physicalRatios C j*x)^2) :=by
    funext j
    rw [hk]
    field_simp [ne_of_gt (P.c_pos j),
      ne_of_gt (show 0<1+R.ratios P j*x by nlinarith [mul_pos (R.ratios_pos P j) hx]),
      ne_of_gt (show 0<1+R.ratios P j*y by nlinarith [mul_pos (R.ratios_pos P j) hy])]
    <;>ring
  rw [hw]
  simp_rw [hk]
  unfold columnMean
  have hnum : (∑ j,R.ratios P j*(P.c j*(1+R.ratios P j*y)/(1+R.ratios P j*x)^2))=
      BDRS.TwoRow.denominator (R.ratios P) P.c x y :=by
    unfold BDRS.TwoRow.denominator
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hnum]
  change BDRS.TwoRow.denominator (R.ratios P) P.c x y/BDRS.TwoRow.numerator (R.ratios P) P.c x y=_
  change (C.low*P.N (P.physicalChart C x) (P.physicalChart C y)+
      C.width*P.rawNumerator (P.physicalChart C x) (P.physicalChart C y))=
    A*BDRS.TwoRow.denominator (P.physicalRatios C) P.c x y at hD
  have heq : P.physicalRatios C=R.ratios P :=funext hk
  rw [heq] at hD hN hn
  have hNpos:=P.N_pos (P.physicalChart_domain C hx) (P.physicalChart_domain C hy)
  have hn' : BDRS.TwoRow.numerator (R.ratios P) P.c x y=
      P.N (P.physicalChart C x) (P.physicalChart C y)/A :=by
    apply (eq_div_iff hA).2
    nlinarith [hN]
  have hd' : BDRS.TwoRow.denominator (R.ratios P) P.c x y=
      (C.low*P.N (P.physicalChart C x) (P.physicalChart C y)+
        C.width*P.rawNumerator (P.physicalChart C x) (P.physicalChart C y))/A :=by
    apply (eq_div_iff hA).2
    nlinarith [hD]
  rw [hd',hn']
  change _=C.low+C.width*(P.rawNumerator (P.physicalChart C x) (P.physicalChart C y)/
    P.N (P.physicalChart C x) (P.physicalChart C y))
  field_simp [hA,ne_of_gt hNpos]
  <;>ring

lemma scalarMap_continuousAt {p : ℝ × ℝ} (hx : 0<p.1) (hy : 0<p.2) :
    ContinuousAt (fun z : ℝ × ℝ=>R.scalarMap P z.1 z.2) p :=by
  let C:=R.chartOnlyParameters
  have hcx : ContinuousAt (fun z : ℝ × ℝ=>P.physicalChart C z.1) p :=by
    exact (continuousAt_const.mul continuousAt_fst).div
      (continuousAt_const.add (continuousAt_const.mul continuousAt_fst))
        (ne_of_gt (show 0<1+R.low*p.1 by nlinarith [mul_pos R.low_pos hx]))
  have hcy : ContinuousAt (fun z : ℝ × ℝ=>P.physicalChart C z.2) p :=by
    exact (continuousAt_const.mul continuousAt_snd).div
      (continuousAt_const.add (continuousAt_const.mul continuousAt_snd))
        (ne_of_gt (show 0<1+R.low*p.2 by nlinarith [mul_pos R.low_pos hy]))
  have hw (j : J) : ContinuousAt (fun z : ℝ × ℝ=>P.extrapWeight
      (P.physicalChart C z.1) (P.physicalChart C z.2) j) p :=by
    exact (continuousAt_const.mul (continuousAt_const.add (continuousAt_const.mul hcy))).div
      ((continuousAt_const.add (continuousAt_const.mul hcx)).pow 2)
      (pow_ne_zero 2 (ne_of_gt (P.L_pos (P.physicalChart_domain C hx) j)))
  have hN : ContinuousAt (fun z : ℝ × ℝ=>P.N (P.physicalChart C z.1) (P.physicalChart C z.2)) p :=
    tendsto_finsetSum _ (fun j _=>hw j)
  have hM : ContinuousAt (fun z : ℝ × ℝ=>P.rawMean (P.physicalChart C z.1) (P.physicalChart C z.2)) p :=by
    exact (tendsto_finsetSum _ (fun j _=>(hw j).mul continuousAt_const)).div hN
      (ne_of_gt (P.N_pos (P.physicalChart_domain C hx) (P.physicalChart_domain C hy)))
  have hm : ContinuousAt (fun z : ℝ × ℝ=>R.physicalMean P z.1 z.2) p :=
    continuousAt_const.add (continuousAt_const.mul hM)
  exact ContinuousAt.comp (f:=fun z : ℝ × ℝ=>R.physicalMean P z.1 z.2) (g:=R.phi)
    (R.phi_derivative (R.physicalMean_pos P hx hy)).continuousAt hm

def fixedScalar : ℝ:=R.phi (R.low+R.width*P.meanW (R.toResponse.implicitStarW P))
lemma fixedScalar_pos : 0<R.fixedScalar P :=R.phi_pos
  (add_pos R.low_pos (mul_pos R.width_pos (P.meanW_bounds _).1))
lemma fixedScalar_arc : R.physicalArc P (R.fixedScalar P)=R.toResponse.implicitStar P :=by
  unfold physicalArc GlobalArc.Model.physicalArc fixedScalar Response.implicitStar
  rw [R.physicalW_phi_mean P (P.meanW_bounds _).1 (P.meanW_bounds _).2]
  exact congrArg P.hilbertArc (R.toResponse.implicitStarW_fixed P)

#print axioms scalarMap_arc
#print axioms physicalMean_profile
#print axioms fixedScalar_arc
end Rows
end
end BDRS.RankTwoArc
