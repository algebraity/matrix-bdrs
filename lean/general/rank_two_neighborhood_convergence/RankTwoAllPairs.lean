import RankTwoConvergence
import GlobalConvergence

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma rank_column_scaled_le (K : Matrix I J ℝ) (u : J → ℝ) :
    Matrix.rank (fun i j => K i j*u j : Matrix I J ℝ) ≤ K.rank := by
  classical
  have heq : (fun i j => K i j*u j : Matrix I J ℝ)=K*Matrix.diagonal u := by
    ext i j
    simp [Matrix.mul_apply,Matrix.diagonal]
  rw [heq]
  exact Matrix.rank_mul_le_left _ _

/-- The literal R3 seed covers arbitrary positive cumulative current/previous pairs.
The rank-two theorem is applied to K diag(Q1), rather than only to K's current-one
original slice. Actual matrix convergence then recovers the SAME K-profile limit. -/
theorem positive_rank_two_history_has_profile_limit
    {K : Matrix I J ℝ} {r : I → ℝ} {c : J → ℝ} {Q : ℕ → J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hrank : K.rank≤2)
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hmass : ∑ i,r i=∑ j,c j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K r c (extrap Q n) j=Q (n+2) j) :
    ∃ u : J → ℝ,(∀ j,0<u j) ∧ u j0=1 ∧
      Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) ∧
      (∀ j,sinkhorn K r c u j=u j) := by
  classical
  let M : Matrix I J ℝ := fun i j => K i j*Q 1 j
  let v : J → ℝ := fun j => Q 1 j/Q 0 j
  have hM : ∀ i j,0<M i j := fun i j => mul_pos (hK i j) (hQ 1 j)
  have hMrank : M.rank≤2 := (rank_column_scaled_le K (Q 1)).trans hrank
  have hv : ∀ j,0<v j := fun j => div_pos (hQ 1 j) (hQ 0 j)
  have hseed : seed K Q=(M,v) := rfl
  obtain ⟨a,b,ha,hb,ht,_,_⟩ :=
    BDRS.RankTwoArc.original_rank_at_most_two_converges hM hMrank hr hc hmass hv
  change Tendsto (fun n => ((bdrsStep r c)^[n] (seed K Q)).1) atTop
    (𝓝 (fun i j => a i*M i j*b j)) at ht
  let w : J → ℝ := fun j => Q 1 j*b j
  let u : J → ℝ := BDRS.ProjectiveReduction.normalize j0 w
  have hw : ∀ j,0<w j := fun j => mul_pos (hQ 1 j) (hb j)
  have hu : ∀ j,0<u j := fun j => div_pos (hw j) (hw j0)
  have hu0 : u j0=1 := by
    dsimp [u,BDRS.ProjectiveReduction.normalize]
    exact div_self (ne_of_gt (hw j0))
  have htshift : Tendsto
      (fun n => ((bdrsStep r c)^[n+1] (seed K Q)).1) atTop
      (𝓝 (fun i j => a i*M i j*b j)) :=
    (tendsto_add_atTop_iff_nat 1).2 ht
  let i0 : I := Classical.arbitrary I
  have hD : ∀ n,0<rowDen K (extrap Q n) i0 := fun n =>
    rowDen_pos hK (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)) i0
  have hmatrix : ∀ n j,((bdrsStep r c)^[n+1] (seed K Q)).1 i0 j=
      r i0*K i0 j*Q (n+2) j/rowDen K (extrap Q n) i0 := by
    intro n j
    have hh := congrArg (fun s : BDRS.Cycle.State I J => s.1 i0 j)
      (R3_orbit hK hr hQ hrec n)
    simpa only [scaledOutput,hrec] using hh
  have hratio : ∀ n j,BDRS.ProjectiveReduction.normalize j0 (Q (n+2)) j=
      (((bdrsStep r c)^[n+1] (seed K Q)).1 i0 j /
        ((bdrsStep r c)^[n+1] (seed K Q)).1 i0 j0)*(K i0 j0/K i0 j) := by
    intro n j
    rw [hmatrix,hmatrix]
    rw [div_div_div_cancel_right₀ (ne_of_gt (hD n))]
    unfold BDRS.ProjectiveReduction.normalize
    field_simp [ne_of_gt (hr i0),ne_of_gt (hK i0 j),ne_of_gt (hK i0 j0),
      ne_of_gt (hQ (n+2) j0),ne_of_gt (hD n)]
    <;> ring
  have hnorm : Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    apply (tendsto_add_atTop_iff_nat (f:=fun n => BDRS.ProjectiveReduction.normalize j0 (Q n) j) 2).1
    have hj := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 htshift i0) j
    have hj0 := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 htshift i0) j0
    have hL0 : 0<a i0*M i0 j0*b j0 :=
      mul_pos (mul_pos (ha i0) (hM i0 j0)) (hb j0)
    have hlim := (hj.div hj0 (ne_of_gt hL0)).mul_const (K i0 j0/K i0 j)
    have heq : (a i0*M i0 j*b j/(a i0*M i0 j0*b j0))*(K i0 j0/K i0 j)=u j := by
      dsimp [M,u,BDRS.ProjectiveReduction.normalize,w]
      field_simp [ne_of_gt (ha i0),ne_of_gt (hK i0 j),ne_of_gt (hK i0 j0),
        ne_of_gt (hQ 1 j0),ne_of_gt (hb j0)]
      <;> ring
    convert hlim using 1
    · funext n
      exact hratio n j
    · exact congrArg (fun t : ℝ => 𝓝 t) heq.symm
  have hfixed := (R1_original j0 hK hr hc hmass hQ hu hnorm hrec).1
  exact ⟨u,hu,hu0,hnorm,hfixed⟩

#print axioms rank_column_scaled_le
#print axioms positive_rank_two_history_has_profile_limit
end
end BDRS.RankTwoNeighborhood
