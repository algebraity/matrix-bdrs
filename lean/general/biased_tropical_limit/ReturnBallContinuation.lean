import AffineReturnDerivative

namespace BDRS.TropicalCertificate
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 100000
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
namespace DerivativeData
variable (C : DerivativeData E)

/-- CONDITIONAL ABSTRACT certificate: finite local C0/C1 and affine-zero-return data derive
the self-map, contraction, unique return point and attraction from the prescribed center.
No physical tropical witness, finite positive kernel, original seed or solver verdict is supplied. -/
theorem exists_unique_return_center_attractor :
    ∃ z : E,‖z-C.center 0‖≤C.radius/2 ∧ C.f^[C.period] z=z ∧
      (∀ x : E,‖x-C.center 0‖≤C.radius →
        Tendsto (fun n=>(C.f^[C.period])^[n] x) atTop (𝓝 z)) ∧
      (∀ w : E,‖w-C.center 0‖≤C.radius → C.f^[C.period] w=w → w=z) :=by
  let S : Set E:=Metric.closedBall (C.center 0) C.radius
  have hclosed : IsClosed S:=Metric.isClosed_closedBall
  letI : CompleteSpace S:=hclosed.isComplete.completeSpace_coe
  letI : Nonempty S:=⟨⟨C.center 0,by simp [S,C.radius_pos.le]⟩⟩
  let F : S → S:=fun x=>⟨C.f^[C.period] x,by
    have hx : ‖(x:E)-C.center 0‖≤C.radius :=by
      simpa only [S,Metric.mem_closedBall,dist_eq_norm] using x.property
    have hh:=C.toPrefixData.return_distance hx
    change dist (C.f^[C.period] (x:E)) (C.center 0)≤C.radius
    rw [dist_eq_norm]
    linarith [C.radius_pos]⟩
  have hLip : LipschitzWith (1/2:NNReal) F :=by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    change dist (C.f^[C.period] (x:E)) (C.f^[C.period] (y:E))≤
      ((1/2:NNReal):ℝ)*dist (x:E) (y:E)
    exact C.return_lipschitz.dist_le_mul (x:E) x.property (y:E) y.property
  have hF : ContractingWith (1/2:NNReal) F:=⟨by norm_num,hLip⟩
  let zs : S:=hF.fixedPoint F
  let z : E:=zs
  have hfixed : C.f^[C.period] z=z :=congrArg Subtype.val hF.fixedPoint_isFixedPt
  have hzball : ‖z-C.center 0‖≤C.radius :=by
    simpa only [S,Metric.mem_closedBall,dist_eq_norm] using zs.property
  have hzhalf:=C.toPrefixData.return_distance hzball
  rw [hfixed] at hzhalf
  refine ⟨z,hzhalf,hfixed,?_,?_⟩
  · intro x hx
    let xs : S:=⟨x,by simpa only [S,Metric.mem_closedBall,dist_eq_norm] using hx⟩
    have hind : ∀ n,((F^[n] xs : S):E)=(C.f^[C.period])^[n] x :=by
      intro n
      induction n with
      | zero=>rfl
      | succ n ih=>
        rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
        change C.f^[C.period] ((F^[n] xs : S):E)=C.f^[C.period] ((C.f^[C.period])^[n] x)
        rw [ih]
    have hh:=continuous_subtype_val.continuousAt.tendsto.comp (hF.tendsto_iterate_fixedPoint xs)
    simpa only [Function.comp_def,hind,z,zs] using hh
  · intro w hw hfix
    let ws : S:=⟨w,by simpa only [S,Metric.mem_closedBall,dist_eq_norm] using hw⟩
    have hws : Function.IsFixedPt F ws :=by
      apply Subtype.ext
      exact hfix
    exact congrArg Subtype.val (hF.fixedPoint_unique hws)

theorem center_return_attraction :
    ∃ z : E,‖z-C.center 0‖≤C.radius/2 ∧ C.f^[C.period] z=z ∧
      Tendsto (fun n=>(C.f^[C.period])^[n] (C.center 0)) atTop (𝓝 z) :=by
  obtain ⟨z,hz,hfixed,hbasin,_⟩:=C.exists_unique_return_center_attractor
  exact ⟨z,hz,hfixed,hbasin _ (by simpa using C.radius_pos.le)⟩

#print axioms exists_unique_return_center_attractor
#print axioms center_return_attraction
end DerivativeData
end
end BDRS.TropicalCertificate
