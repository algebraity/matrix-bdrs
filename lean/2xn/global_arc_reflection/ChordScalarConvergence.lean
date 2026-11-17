import ChordPhysicalAbsorber
import GeneralCorrelationWork
import BernoulliDegenerate

namespace BDRS.GlobalArc
open BDRS.TwoRow Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def chordFixedScalar : ℝ :=
  R.rho/(R.low+R.width*P.meanW (P.implicitStarW R))

lemma chordFixedScalar_pos : 0<P.chordFixedScalar R :=by
  have hm:=P.meanW_bounds (P.implicitStarW R)
  exact div_pos R.rho_pos (add_pos_of_pos_of_nonneg R.low_pos (mul_nonneg R.width_pos.le hm.1.le))

lemma chordFixedScalar_endpoint : P.physicalW R (P.chordFixedScalar R)=P.implicitStarW R :=by
  unfold physicalW chordFixedScalar
  rw [P.physicalChart_row_mean R (P.meanW_bounds (P.implicitStarW R)).1.le]
  exact P.implicitStarW_fixed R

lemma chordFixedScalar_arc : P.physicalArc R (P.chordFixedScalar R)=P.implicitStar R :=by
  unfold physicalArc implicitStar
  rw [P.chordFixedScalar_endpoint]

lemma physicalArc_arcPoint {x : ℝ} (hx : 0<x) :
    P.arcPoint (P.physicalArc R x)=P.physicalChart R x :=by
  unfold arcPoint physicalArc
  change Real.exp (P.arcIso.symm (P.arcIso (P.physicalW R x)))-1=P.physicalChart R x
  rw [P.arcIso.symm_apply_apply,P.physicalW_chart R hx]

/-- All positive scalar histories converge to the derived physical fixed point, with no dynamical premise. -/
theorem physical_scalar_history_converges {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=scalarMap (P.physicalRatios R) P.c R.rho (X (n+1)) (X n)) :
    Tendsto X atTop (𝓝 (P.chordFixedScalar R)) :=by
  have harc:=P.physical_arc_history_converges R hX hrec
  have hpoint:=P.arcPoint_continuous.continuousAt.tendsto.comp harc
  have hlimit : Tendsto (fun n=>P.physicalChart R (X n)) atTop
      (𝓝 (P.physicalChart R (P.chordFixedScalar R))) :=by
    simp_rw [←P.chordFixedScalar_arc R,P.physicalArc_arcPoint R (P.chordFixedScalar_pos R)] at hpoint
    simpa only [Function.comp_def,P.physicalArc_arcPoint R (hX _)] using hpoint
  have hden : R.width-R.low*P.physicalChart R (P.chordFixedScalar R)≠0 :=by
    rw [P.physicalInverse_denominator R (P.chordFixedScalar_pos R)]
    exact ne_of_gt (div_pos R.width_pos (by nlinarith [mul_pos R.low_pos (P.chordFixedScalar_pos R)]))
  have hc : ContinuousAt (P.physicalInverse R) (P.physicalChart R (P.chordFixedScalar R)) :=
    continuousAt_id.div (continuousAt_const.sub (continuousAt_const.mul continuousAt_id)) hden
  have hh:=hc.tendsto.comp hlimit
  simpa only [Function.comp_def,P.physicalInverse_chart R (hX _),
    P.physicalInverse_chart R (P.chordFixedScalar_pos R)] using hh

#print axioms chordFixedScalar_pos
#print axioms chordFixedScalar_arc
#print axioms physical_scalar_history_converges
end Model

/-- Every positive finite two-row scalar history, arbitrary positive masses and target ratio. -/
theorem scalar_history_converges [Nonempty J] {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=scalarMap k c rho (X (n+1)) (X n)) :
    ∃ s : ℝ,0<s ∧ Tendsto X atTop (𝓝 s) :=by
  classical
  by_cases hconst : ∀ i j,k i=k j
  · let j0 : J:=Classical.arbitrary J
    have ht : ∀ n,X (n+2)=rho/k j0 :=by
      intro n
      rw [hrec n]
      exact BDRS.TwoRow.Bernoulli.scalarMap_constant_ratios hk hc (hX (n+1)) (hX n) hconst j0
    refine ⟨rho/k j0,div_pos hrho (hk j0),?_⟩
    apply (tendsto_add_atTop_iff_nat (f:=X) 2).1
    have heq : (fun n=>X (n+2))=(fun _ : ℕ=>rho/k j0) :=funext ht
    rw [heq]
    exact tendsto_const_nhds
  · push_neg at hconst
    obtain ⟨P,R,hr,hcm,hkm⟩:=positive_endpoint_model_exists hk hc hrho hconst
    have htotal : (∑ j,c j)≠0 :=ne_of_gt (Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty)
    have hcEq : P.c=(fun j=>(1/(∑ h,c h))*c j) :=by
      funext j
      rw [hcm]
      ring
    have hkEq : P.physicalRatios R=k :=funext hkm
    have hnorm : ∀ x y,scalarMap (P.physicalRatios R) P.c R.rho x y=scalarMap k c rho x y :=by
      intro x y
      rw [hkEq,hcEq,hr]
      exact scalarMap_mass_scaling _ _ _ _ _ (one_div_ne_zero htotal)
    refine ⟨P.chordFixedScalar R,P.chordFixedScalar_pos R,?_⟩
    apply P.physical_scalar_history_converges R hX
    intro n
    rw [hnorm]
    exact hrec n

#print axioms scalar_history_converges
end
end BDRS.GlobalArc
