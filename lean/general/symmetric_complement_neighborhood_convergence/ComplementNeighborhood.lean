import PhysicalNeighborhoodFromAllPairs
import ComplementTargetScale
import OriginalNeighborhood

namespace BDRS.ComplementNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 400000

/-- An AMBIENT open physical neighborhood of EVERY positive complementary
base. All pair/local/absorber/entry premises are DERIVED from the literal
base theorem and actual data; nearby data may break symmetry and uniformity. -/
theorem symmetric_complement_all_pairs_neighborhood
    {a C : ℝ} (ha0 : 0≤a) (ha1 : a<1) (hC : 0<C) :
    ∃ U : Set (Parameter Index Index),IsOpen U ∧ (kernel a,targets C,targets C)∈U ∧
      ∀ p∈U,(∀ i j,0<p.1 i j) ∧ (∀ i,0<p.2.1 i) ∧ (∀ j,0<p.2.2 j) ∧
        ∃ z : PairState Index (0:Index),IsFixedPt (logPairMap p.1 p.2.1 p.2.2 0) z ∧
          ∀ x,Tendsto (fun n => (logPairMap p.1 p.2.1 p.2.2 0)^[n] x) atTop (𝓝 z) := by
  have hbase (x : PairState Index (0:Index)) :
      Tendsto (fun n => (logPairMap (kernel a) (targets C) (targets C) 0)^[n] x)
        atTop (𝓝 (anchoredLog 0 ones,anchoredLog 0 ones)) := by
    have hz : (anchoredLog (0:Index) ones,anchoredLog (0:Index) ones)=(0:PairState Index 0) :=
      Prod.ext anchoredLog_ones_zero anchoredLog_ones_zero
    rw [hz]
    exact complement_uniform_all_pairs_attracted ha0 ha1 hC x
  exact physical_neighborhood_from_allpairs (0:Index) (kernel_pos ha1)
    (targets_pos hC) (targets_pos hC) ones_pos (by rfl)
    (complement_uniform_fixed_column ha1 hC) hbase

/-- Complete SAME-original neighborhood convergence about Ka at any base
total C. Nearby H is unrestricted in the open set, r/c may be nonuniform
and have ANY nearby equal total. Only original membership, equal masses
and the positive original auxiliary are required at each nearby datum. -/
theorem symmetric_complement_original_convergence_neighborhood
    {a C : ℝ} (ha0 : 0≤a) (ha1 : a<1) (hC : 0<C) :
    ∃ U : Set (Parameter Index Index),IsOpen U ∧ (kernel a,targets C,targets C)∈U ∧
      ∀ (H : Index → Index → ℝ) (r c v : Index → ℝ),
        (H,r,c)∈U → (∑ i,r i=∑ j,c j) → (∀ j,0<v j) →
          ∃ l b : Index → ℝ,(∀ i,0<l i) ∧ (∀ j,0<b j) ∧
            Tendsto (fun n => ((bdrsStep r c)^[n] (H,v)).1) atTop
              (𝓝 (fun i j => l i*H i j*b j)) ∧
            (∀ i,∑ j,l i*H i j*b j=r i) ∧ (∀ j,∑ i,l i*H i j*b j=c j) := by
  obtain ⟨U,hU,hbase,hnear⟩ := symmetric_complement_all_pairs_neighborhood ha0 ha1 hC
  refine ⟨U,hU,hbase,?_⟩
  intro H r c v hmem hmass hv
  obtain ⟨hH,hr,hc,z,_,hatt⟩ := hnear (H,r,c) hmem
  exact original_converges_of_all_pairs_attracted 0 hH hr hc hmass hv hatt

#print axioms symmetric_complement_all_pairs_neighborhood
#print axioms symmetric_complement_original_convergence_neighborhood
end
end BDRS.ComplementNeighborhood
