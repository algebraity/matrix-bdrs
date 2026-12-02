import OriginalNeighborhood
import Mathlib.Topology.MetricSpace.Thickening

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Literal actual original convergence property, with positivity retained and
all starts/common-total margins quantified. No local-basin premise is included. -/
def OriginalConvergentParameter (p : Parameter I J) : Prop :=
  (∀ i j,0<p.1 i j) ∧ (∀ i,0<p.2.1 i) ∧ (∀ j,0<p.2.2 j) ∧
    ∀ v : J → ℝ,(∑ i,p.2.1 i=∑ j,p.2.2 j) → (∀ j,0<v j) →
      ∃ a : I → ℝ,∃ b : J → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
        Tendsto (fun n => ((bdrsStep p.2.1 p.2.2)^[n] (p.1,v)).1) atTop
          (𝓝 (fun i j => a i*p.1 i j*b j)) ∧
        (∀ i,∑ j,a i*p.1 i j*b j=p.2.1 i) ∧ (∀ j,∑ i,a i*p.1 i j*b j=p.2.2 j)

/-- A positive norm radius about each rank-two datum. The norm is one fixed
finite-coordinate norm; the conclusion concerns every original iteration. -/
theorem rank_two_original_convergence_radius
    {K0 : I → J → ℝ} {r0 : I → ℝ} {c0 : J → ℝ}
    (hK0 : ∀ i j,0<K0 i j) (hrank : Matrix.rank K0≤2)
    (hr0 : ∀ i,0<r0 i) (hc0 : ∀ j,0<c0 j)
    (hmass0 : ∑ i,r0 i=∑ j,c0 j) :
    ∃ eps : ℝ,0<eps ∧ ∀ p : Parameter I J,
      ‖p-((K0,r0,c0):Parameter I J)‖<eps → OriginalConvergentParameter p := by
  classical
  let j0 : J := Classical.arbitrary J
  obtain ⟨U,hU,h0,hnear⟩ := rank_two_has_all_pairs_neighborhood j0 hK0 hrank hr0 hc0 hmass0
  let p0 : Parameter I J := (K0,r0,c0)
  have hp0 : p0∈U := h0
  obtain ⟨eps,heps,hball⟩ := Metric.mem_nhds_iff.1 (hU.mem_nhds hp0)
  refine ⟨eps,heps,?_⟩
  intro p hp
  have hmem : p∈U := by
    apply hball
    apply Metric.mem_ball.2
    change dist p p0<eps
    rw [dist_eq_norm]
    exact hp
  obtain ⟨hK,hr,hc,z,_,hatt⟩ := hnear p hmem
  refine ⟨hK,hr,hc,?_⟩
  intro v hmass hv
  exact original_converges_of_all_pairs_attracted j0 hK hr hc hmass hv hatt

/-- One positive distance threshold works uniformly around any COMPACT family
of positive rank-two equal-total data. No numerical threshold is supplied. -/
theorem compact_rank_two_uniform_original_neighborhood
    {S : Set (Parameter I J)} (hS : IsCompact S)
    (hpositive : ∀ p∈S,(∀ i j,0<p.1 i j) ∧ (∀ i,0<p.2.1 i) ∧ (∀ j,0<p.2.2 j))
    (hrank : ∀ p∈S,Matrix.rank p.1≤2)
    (hmass : ∀ p∈S,∑ i,p.2.1 i=∑ j,p.2.2 j) :
    ∃ eps : ℝ,0<eps ∧ ∀ p∈Metric.thickening eps S,OriginalConvergentParameter p := by
  classical
  let j0 : J := Classical.arbitrary J
  have hlocal : ∀ p∈S,∃ U : Set (Parameter I J),
      IsOpen U ∧ p∈U ∧ ∀ t∈U,OriginalConvergentParameter t := by
    intro p hp
    obtain ⟨hK,hr,hc⟩ := hpositive p hp
    obtain ⟨U,hU,hpU,hnear⟩ := rank_two_has_all_pairs_neighborhood j0 hK (hrank p hp) hr hc (hmass p hp)
    refine ⟨U,hU,hpU,?_⟩
    intro t ht
    obtain ⟨hKt,hrt,hct,z,_,hatt⟩ := hnear t ht
    refine ⟨hKt,hrt,hct,?_⟩
    intro v hmassv hv
    exact original_converges_of_all_pairs_attracted j0 hKt hrt hct hmassv hv hatt
  let U : Set (Parameter I J) := ⋃ p : S,Classical.choose (hlocal p.val p.property)
  have hU : IsOpen U := isOpen_iUnion fun p => (Classical.choose_spec (hlocal p.val p.property)).1
  have hSU : S⊆U := by
    intro p hp
    exact mem_iUnion.2 ⟨⟨p,hp⟩,(Classical.choose_spec (hlocal p hp)).2.1⟩
  obtain ⟨eps,heps,hepsU⟩ := hS.exists_thickening_subset_open hU hSU
  refine ⟨eps,heps,?_⟩
  intro p hp
  obtain ⟨s,hs⟩ := mem_iUnion.1 (hepsU hp)
  exact (Classical.choose_spec (hlocal s.val s.property)).2.2 p hs

#print axioms rank_two_original_convergence_radius
#print axioms compact_rank_two_uniform_original_neighborhood
end
end BDRS.RankTwoNeighborhood
