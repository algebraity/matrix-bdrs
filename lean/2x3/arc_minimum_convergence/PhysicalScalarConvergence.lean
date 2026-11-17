import ArcMinimumDiagonal
import PhysicalScalarChart

namespace BDRS.ArcMinimum
open Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace ThreeSupport
variable {P : GlobalArc.Model J} (T : ThreeSupport P) (R : GlobalArc.RowParameters)

theorem physical_history_converges {star : ℝ} (hs : 0<star)
    (hbalance : (∑ j,P.c j*(P.physicalRatios R j*star)/(1+P.physicalRatios R j*star))=
      R.rho/(1+R.rho))
    (halign : (1+(R.low+R.width)*star)/(1+R.low*star)=
      T.mass 2*(1-T.middle)/(T.mass 0*T.middle))
    {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho
      (X (n+1)) (X n)) : Tendsto X atTop (𝓝 star) := by
  have hWstar : P.physicalW R star=T.anchorW := by
    rw [P.physicalW_endpoint_ratio R hs,halign]
    rfl
  have hfixed:=P.physical_balanced_fixed R hs hbalance
  have hdiag : P.diagonalW R T.anchorW=T.anchorW := by
    have hh:=P.physicalW_scalarMap R hs hs
    rw [hfixed] at hh
    rw [P.rawMean_self (P.physicalChart_domain R hs)] at hh
    rw [←hWstar]
    unfold GlobalArc.Model.diagonalW GlobalArc.Model.meanW
    rw [P.physicalW_chart R hs]
    exact hh.symm
  let q : ℕ → ℝ:=fun n=>P.hilbertArc (P.physicalW R (X n))
  have hi : ∀ n,P.arcIso.symm (q n)=P.physicalW R (X n) := by
    intro n
    exact P.arcIso.symm_apply_apply _
  have hqr : ∀ n,q (n+2)=P.hilbertArc
      (P.pairOutputW R (P.arcIso.symm (q (n+1))) (P.arcIso.symm (q n))) := by
    intro n
    rw [hi (n+1),hi n]
    change P.hilbertArc (P.physicalW R (X (n+2)))=P.hilbertArc
      (P.pairOutputW R (P.physicalW R (X (n+1))) (P.physicalW R (X n)))
    rw [hrec n,P.physicalW_scalarMap R (hX (n+1)) (hX n)]
    unfold GlobalArc.Model.pairOutputW
    rw [P.physicalW_chart R (hX (n+1)),P.physicalW_chart R (hX n)]
  have hq:=T.actual_pair_history_converges R hdiag hqr
  have hw:=P.arcIso.symm.continuous.continuousAt.tendsto.comp hq
  have hstarInv : P.arcIso.symm (P.hilbertArc T.anchorW)=T.anchorW :=
    P.arcIso.symm_apply_apply _
  have hW : Tendsto (fun n=>P.physicalW R (X n)) atTop (𝓝 T.anchorW) := by
    simpa only [Function.comp_def,hi,hstarInv] using hw
  have ht:=((Real.continuous_exp.continuousAt.tendsto).comp hW).sub_const 1
  have hchart : Tendsto (fun n=>P.physicalChart R (X n)) atTop
      (𝓝 (P.physicalChart R star)) := by
    convert ht using 1
    · funext n
      exact (P.physicalW_chart R (hX n)).symm
    · rw [←hWstar,P.physicalW_chart R hs]
  have hden : R.width-R.low*P.physicalChart R star≠0 := by
    rw [P.physicalInverse_denominator R hs]
    exact ne_of_gt (div_pos R.width_pos
      (by nlinarith [mul_pos R.low_pos hs] : 0<1+R.low*star))
  have hInv : ContinuousAt (P.physicalInverse R) (P.physicalChart R star) :=
    continuousAt_id.div (continuousAt_const.sub (continuousAt_const.mul continuousAt_id)) hden
  have hx:=hInv.tendsto.comp hchart
  convert hx using 1
  · funext n
    exact (P.physicalInverse_chart R (hX n)).symm
  · rw [P.physicalInverse_chart R hs]

#print axioms physical_history_converges
end ThreeSupport
end
end BDRS.ArcMinimum
