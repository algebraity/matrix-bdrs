import MixedOriginalConvergence
import RankOne

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Every strictly positive finite original matrix of ordinary rank at most two converges,
with arbitrary positive prescribed equal-total marginals and every positive original start.
The attained positive factorization, scalar dynamics and all convergence hypotheses are DERIVED. -/
theorem original_rank_at_most_two_converges {K : Matrix I J ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hrank : K.rank≤2) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j) :
    ∃ a : I → ℝ,∃ b : J → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) :=by
  classical
  rcases positive_factor_or_rank_one hK hrank with hone|hfactor
  · obtain ⟨s,d,hs,hd,hrep⟩:=hone
    have heq : K=BDRS.GroupedColumns.rankOneMatrix s d :=by
      funext i j
      exact hrep i j
    rw [heq]
    exact BDRS.GroupedColumns.rankOne_bdrs_converges hs hd hr hc hmass hv
  · let F : PositiveFactor K:=Classical.choice hfactor
    obtain ⟨P,E,_,hcm,hkm⟩:=GlobalArc.positive_endpoint_model_exists F.k_pos hc
      (by norm_num : (0:ℝ)<1) F.nonconstant
    let R : Rows I:={
      A:=F.A
      B:=F.B
      r:=r
      A_nonneg:=F.A_nonneg
      B_nonneg:=F.B_nonneg
      row_pos:=F.row_pos
      r_pos:=hr
      pureA:=F.pureA
      pureB:=F.pureB
      atA:=F.atA
      atB:=F.atB
      low:=E.low
      width:=E.width
      low_pos:=E.low_pos
      width_pos:=E.width_pos }
    have hrat : R.ratios P=F.k :=by
      funext j
      exact hkm j
    have hrep : R.physicalMatrix F.d (R.ratios P)=K :=by
      rw [hrat]
      funext i j
      exact (F.identity i j).symm
    have hC : 0<∑ j,c j :=Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty
    have hc' : ∀ j,c j=(∑ h,c h)*P.c j :=by
      intro j
      rw [hcm]
      field_simp [ne_of_gt hC]
    have hh:=R.original_factor_model_converges P F.d_pos hC hc' hmass hv
    simpa only [hrep] using hh

#print axioms original_rank_at_most_two_converges
end
end BDRS.RankTwoArc
