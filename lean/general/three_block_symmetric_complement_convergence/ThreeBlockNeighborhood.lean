import ThreeBlockConvergence
import ThreeBlockRank
import PhysicalNeighborhoodFromAllPairs
import OriginalNeighborhood

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.ComplementNeighborhood Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 400000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

/-- The actual block base supplies EVERY fixed-column/all-pair field.
Nearby matrices and target vectors may break all block symmetries. -/
theorem all_pairs_neighborhood (j0 : J) :
    ∃ U : Set (Parameter I J),IsOpen U ∧ (D.matrix,D.r,D.c)∈U ∧
      ∀ p∈U,(∀ i j,0<p.1 i j) ∧ (∀ i,0<p.2.1 i) ∧ (∀ j,0<p.2.2 j) ∧
        ∃ z : PairState J j0,IsFixedPt (logPairMap p.1 p.2.1 p.2.2 j0) z ∧
          ∀ x,Tendsto (fun n => (logPairMap p.1 p.2.1 p.2.2 j0)^[n] x) atTop (𝓝 z) := by
  exact physical_neighborhood_from_allpairs j0 D.matrix_pos D.r_pos D.c_pos
    (D.normalized_profile_pos j0) (D.normalized_profile_one j0)
    (D.normalized_profile_fixed j0) (D.all_pairs_attracted j0)

/-- An ambient-open SAME-original convergence neighborhood about every
literal positive block base, at any nearby equal total and auxiliary.
No block/rank/local/entry/budget hypothesis remains on nearby data. -/
theorem original_convergence_neighborhood :
    ∃ U : Set (Parameter I J),IsOpen U ∧ (D.matrix,D.r,D.c)∈U ∧
      ∀ (H : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ),
        (H,r,c)∈U → (∑ i,r i=∑ j,c j) → (∀ j,0<v j) →
          ∃ l : I → ℝ,∃ b : J → ℝ,(∀ i,0<l i) ∧ (∀ j,0<b j) ∧
            Tendsto (fun n => ((bdrsStep r c)^[n] (H,v)).1) atTop
              (𝓝 (fun i j => l i*H i j*b j)) ∧
            (∀ i,∑ j,l i*H i j*b j=r i) ∧ (∀ j,∑ i,l i*H i j*b j=c j) := by
  classical
  let j0 : J := Classical.arbitrary J
  obtain ⟨U,hU,hbase,hnear⟩ := D.all_pairs_neighborhood j0
  refine ⟨U,hU,hbase,?_⟩
  intro H r c v hmem hmass hv
  obtain ⟨hH,hr,hc,z,_,hatt⟩ := hnear (H,r,c) hmem
  exact original_converges_of_all_pairs_attracted j0 hH hr hc hmass hv hatt

#print axioms all_pairs_neighborhood
#print axioms original_convergence_neighborhood
end Data
end
end BDRS.ThreeBlockComplement
