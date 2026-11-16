import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic

namespace BDRS.RationalRoot
open Metric Set
noncomputable section

/-- A preconditioned residual has a zero when its Newton map contracts a closed ball.
The contraction and displacement are hypotheses, rather than finite-certificate claims. -/
theorem root_of_closed_ball_contraction {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]
    (F C : E → E) (x₀ : E) (r κ : ℝ)
    (hr : 0 ≤ r) (hκ : 0 ≤ κ) (hκ1 : κ < 1)
    (hC : Function.Injective C) (hC0 : C 0=0)
    (hcontract : ∀ x, ‖x-x₀‖≤r → ∀ y, ‖y-x₀‖≤r →
      ‖(x-C (F x))-(y-C (F y))‖≤κ*‖x-y‖)
    (hmove : ‖C (F x₀)‖≤(1-κ)*r) :
    ∃ x, ‖x-x₀‖≤r ∧ F x=0 := by
  let G : E → E := fun x => x-C (F x)
  have hself : ∀ x, ‖x-x₀‖≤r → ‖G x-x₀‖≤r := by
    intro x hx
    have hxx := hcontract x hx x₀ (by simpa using hr)
    have hbase : ‖G x₀-x₀‖=‖C (F x₀)‖ := by simp [G]
    calc
      ‖G x-x₀‖ = ‖(G x-G x₀)+(G x₀-x₀)‖ := by congr 1; abel
      _ ≤ ‖G x-G x₀‖+‖G x₀-x₀‖ := norm_add_le _ _
      _ ≤ κ*r+(1-κ)*r := add_le_add
        (hxx.trans (mul_le_mul_of_nonneg_left hx hκ)) (hbase.le.trans hmove)
      _ = r := by ring
  let B := closedBall x₀ r
  letI : CompleteSpace B := isClosed_closedBall.isComplete.completeSpace_coe
  letI : Nonempty B := ⟨⟨x₀,by simp [B,hr]⟩⟩
  let GB : B → B := fun x => ⟨G x,by
    simpa only [B,mem_closedBall,dist_eq_norm] using
      hself x (by simpa only [B,mem_closedBall,dist_eq_norm] using x.property)⟩
  let k : NNReal := ⟨κ,hκ⟩
  have hLip : LipschitzWith k GB := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    change dist (G (x:E)) (G (y:E))≤κ*dist (x:E) (y:E)
    rw [dist_eq_norm,dist_eq_norm]
    exact hcontract x (by simpa only [B,mem_closedBall,dist_eq_norm] using x.property)
      y (by simpa only [B,mem_closedBall,dist_eq_norm] using y.property)
  have hG : ContractingWith k GB := ⟨hκ1,hLip⟩
  let xb : B := hG.fixedPoint GB
  have hfixed : G (xb:E)=(xb:E) := congrArg Subtype.val hG.fixedPoint_isFixedPt
  have hz : C (F (xb:E))=0 := by
    change (xb:E)-C (F (xb:E))=(xb:E) at hfixed
    exact (sub_eq_self.mp hfixed)
  refine ⟨xb,?_,hC (hz.trans hC0.symm)⟩
  simpa only [B,mem_closedBall,dist_eq_norm] using xb.property

#print axioms root_of_closed_ball_contraction
end
end BDRS.RationalRoot
