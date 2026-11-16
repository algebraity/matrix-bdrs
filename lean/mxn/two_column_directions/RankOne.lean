import MatrixBridge

namespace BDRS.GroupedColumns
open BDRS.Cycle BDRS.ProjectiveReduction
open Filter
open scoped BigOperators Topology
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def rankOneMatrix (p : I → ℝ) (b : J → ℝ) (i : I) (j : J) : ℝ := p i*b j
lemma rankOneMatrix_pos {p : I → ℝ} {b : J → ℝ}
    (hp : ∀ i, 0 < p i) (hb : ∀ j, 0 < b j) (i : I) (j : J) : 0 < rankOneMatrix p b i j := mul_pos (hp i) (hb j)
lemma rowDen_rankOne (p : I → ℝ) (b z : J → ℝ) (i : I) :
    rowDen (rankOneMatrix p b) z i = p i*(∑ j, b j*z j) := by
  unfold rowDen rankOneMatrix
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
lemma colDen_rankOne {p : I → ℝ} {b z : J → ℝ} (r : I → ℝ)
    (hp : ∀ i, 0 < p i) (hb : ∀ j, 0 < b j) (hz : ∀ j, 0 < z j) (j : J) :
    colDen (rankOneMatrix p b) r z j = b j*(∑ i, r i)/(∑ h, b h*z h) := by
  have hT : (∑ h, b h*z h) ≠ 0 := ne_of_gt (Finset.sum_pos (fun h _ => mul_pos (hb h) (hz h)) Finset.univ_nonempty)
  unfold colDen
  simp only [rowDen_rankOne]
  rw [Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  unfold rankOneMatrix
  field_simp [ne_of_gt (hp i),hT]
  <;> ring
lemma rankOne_sinkhorn_ratio {p : I → ℝ} {b c z : J → ℝ} {r : I → ℝ}
    (hp : ∀ i, 0 < p i) (hb : ∀ j, 0 < b j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) (j j0 : J) :
    sinkhorn (rankOneMatrix p b) r c z j/sinkhorn (rankOneMatrix p b) r c z j0 =
      (c j/b j)/(c j0/b j0) := by
  have hT : (∑ h, b h*z h) ≠ 0 := ne_of_gt (Finset.sum_pos (fun h _ => mul_pos (hb h) (hz h)) Finset.univ_nonempty)
  have hR : (∑ i, r i) ≠ 0 := ne_of_gt (Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty)
  unfold sinkhorn
  rw [colDen_rankOne r hp hb hz,colDen_rankOne r hp hb hz]
  field_simp [ne_of_gt (hb j),ne_of_gt (hb j0),ne_of_gt (hc j0),hT,hR]

/-- The one-column-direction case, including matrices with a single column. -/
theorem rankOne_bdrs_converges {p : I → ℝ} {b c v : J → ℝ} {r : I → ℝ}
    (hp : ∀ i, 0 < p i) (hb : ∀ j, 0 < b j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j) :
    ∃ a : I → ℝ, ∃ d : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < d j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (rankOneMatrix p b,v)).1)
        atTop (𝓝 (fun i j => a i*rankOneMatrix p b i j*d j)) ∧
      (∀ i, ∑ j, a i*rankOneMatrix p b i j*d j = r i) ∧
      (∀ j, ∑ i, a i*rankOneMatrix p b i j*d j = c j) := by
  have hM := rankOneMatrix_pos hp hb
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hM hr hc hv
  let j0 := Classical.arbitrary J
  let u : J → ℝ := fun j => (c j/b j)/(c j0/b j0)
  have hu : ∀ j, 0 < u j := fun j => div_pos (div_pos (hc j) (hb j)) (div_pos (hc j0) (hb j0))
  have heq : (fun n => ProjectiveReduction.normalize j0 (Q (n+2))) = (fun _ : ℕ => u) := by
    funext n j
    unfold ProjectiveReduction.normalize
    rw [←hrec n j,←hrec n j0]
    exact rankOne_sinkhorn_ratio hp hb hr hc
      (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)) j j0
  have hnorm : Tendsto (fun n => ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply (tendsto_add_atTop_iff_nat 2).1
    rw [heq]
    exact tendsto_const_nhds
  have hresult := R1_original j0 hM hr hc hmass hQ hu hnorm hrec
  let a : I → ℝ := fun i => r i/rowDen (rankOneMatrix p b) u i
  have ha : ∀ i, 0 < a i := fun i => div_pos (hr i) (rowDen_pos hM hu i)
  have houtput : scaledOutput (rankOneMatrix p b) r c u =
      (fun i j => a i*rankOneMatrix p b i j*u j) := by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [a]
    ring
  refine ⟨a,u,ha,hu,?_,?_,?_⟩
  · simpa only [hseed,houtput] using hresult.2.1
  · simpa only [houtput] using hresult.2.2.1
  · simpa only [houtput] using hresult.2.2.2

#print axioms rankOne_bdrs_converges
end
end BDRS.GroupedColumns
