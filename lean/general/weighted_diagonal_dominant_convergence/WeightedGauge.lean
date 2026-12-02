import WeightedOriginal

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def gaugedKernel (c : I → ℝ) (b : ℝ) (d e : I → ℝ) (i j : I) : ℝ :=d i*kernel c b i j*e j

lemma gaugedKernel_pos {c d e : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (i j : I) : 0<gaugedKernel c b d e i j :=
  mul_pos (mul_pos (hd i) (kernel_pos hc hb i j)) (he j)

lemma gauged_rowDen (c d e x : I → ℝ) (b : ℝ) (i : I) :
    rowDen (gaugedKernel c b d e) x i=d i*rowDen (kernel c b) (fun j=>e j*x j) i :=by
  unfold rowDen gaugedKernel
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma gauged_colDen {c d e x : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (hx : ∀ i,0<x i) (r : I → ℝ) (j : I) :
    colDen (gaugedKernel c b d e) r x j=e j*colDen (kernel c b) r (fun j=>e j*x j) j :=by
  unfold colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [gauged_rowDen]
  unfold gaugedKernel
  field_simp [ne_of_gt (hd i),ne_of_gt (rowDen_pos (kernel_pos hc hb) (fun j=>mul_pos (he j) (hx j)) i)]
  <;> ring

lemma gauged_response {c d e x : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (hx : ∀ i,0<x i) (j : I) :
    sinkhorn (gaugedKernel c b d e) (fun i=>C*c i) (fun i=>C*c i) x j=
      sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (fun j=>e j*x j) j/e j :=by
  unfold sinkhorn
  rw [gauged_colDen hc hb hd he hx]
  field_simp [ne_of_gt (he j),ne_of_gt (colDen_pos (kernel_pos hc hb)
    (fun i=>mul_pos hC (hc i)) (fun j=>mul_pos (he j) (hx j)) j)]

lemma gauged_extrap {e : I → ℝ} {Q : ℕ → I → ℝ}
    (he : ∀ i,0<e i) (hQ : ∀ n i,0<Q n i) (n : ℕ) :
    extrap (fun n i=>e i*Q n i) n=(fun i=>e i*extrap Q n i) :=by
  funext i
  unfold extrap
  field_simp [ne_of_gt (he i),ne_of_gt (hQ n i)]
  <;> ring

theorem gauged_history_profile_converges {c d e : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (gaugedKernel c b d e) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (j0 : I) : Tendsto (fun n=>normalize j0 (Q n)) atTop (𝓝 (fun j=>e j0/e j)) :=by
  let U : ℕ → I → ℝ:=fun n i=>e i*Q n i
  have hU : ∀ n i,0<U n i:=fun n i=>mul_pos (he i) (hQ n i)
  have hUrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap U n) i=U (n+2) i :=by
    intro n i
    rw [gauged_extrap he hQ]
    have h:=gauged_response hc hb hC hd he (bare_pos hQ n) i
    rw [hrec n i] at h
    have hh:=(eq_div_iff (ne_of_gt (he i))).1 h
    simpa only [U,mul_comm] using hh.symm
  have hlim:=weighted_history_profile_converges hc hcs hb hC hU hUrec j0
  apply tendsto_pi_nhds.2
  intro i
  have hi:=(tendsto_pi_nhds.1 hlim i).const_mul (e j0/e i)
  have heq (n : ℕ) : (e j0/e i)*normalize j0 (U n) i=normalize j0 (Q n) i :=by
    unfold BDRS.ProjectiveReduction.normalize U
    field_simp [ne_of_gt (he i),ne_of_gt (he j0),ne_of_gt (hQ n j0)]
    <;> ring
  have ht:=hi.congr' (Eventually.of_forall heq)
  simpa only [mul_one] using ht

lemma gauged_rowDen_profile {c d e : I → ℝ} {b : ℝ}
    (hcs : ∑ i,c i=1) (he : ∀ i,0<e i) (j0 i : I) :
    rowDen (gaugedKernel c b d e) (fun j=>e j0/e j) i=d i*e j0*(1+b) :=by
  rw [gauged_rowDen]
  have hfun : (fun j=>e j*(e j0/e j))=(fun _=>e j0) :=by
    funext j
    field_simp [ne_of_gt (he j)]
  rw [hfun]
  have hrow : rowDen (kernel c b) (fun _=>e j0) i=e j0*(1+b) :=by
    have h:=rowDen_homogeneous (kernel c b) (fun _=>1) (e j0) i
    simpa only [mul_one,kernel_row_sum hcs] using h
  rw [hrow]
  ring

theorem weighted_gauged_original_limit {c d e v : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (gaugedKernel c b d e,v)).1)
      atTop (𝓝 (limitMatrix c b C)) ∧
    (∀ i,∑ j,limitMatrix c b C i j=C*c i) ∧
    (∀ j,∑ i,limitMatrix c b C i j=C*c j) :=by
  have hK:=gaugedKernel_pos hc hb hd he
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence hK ht ht hv
  let j0 : I:=Classical.choice inferInstance
  have hu : ∀ j,0<e j0/e j:=fun j=>div_pos (he j0) (he j)
  have hl:=gauged_history_profile_converges hc hcs hb hC hd he hQ hrec j0
  have h:=R1_original j0 hK ht ht rfl hQ hu hl hrec
  have hS : 0<1+b:=by linarith
  have hout : scaledOutput (gaugedKernel c b d e) (fun i=>C*c i) (fun i=>C*c i)
      (fun j=>e j0/e j)=limitMatrix c b C :=by
    funext i j
    unfold scaledOutput
    rw [h.1 j,gauged_rowDen_profile hcs he]
    unfold gaugedKernel limitMatrix
    field_simp [ne_of_gt (hd i),ne_of_gt (he j),ne_of_gt (he j0),ne_of_gt hS]
    <;> ring
  rw [hseed,hout] at h
  exact ⟨h.2.1,h.2.2.1,h.2.2.2⟩

theorem weighted_gauged_original_converges {c d e v : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hd : ∀ i,0<d i) (he : ∀ i,0<e i) (hv : ∀ i,0<v i) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (gaugedKernel c b d e,v)).1)
        atTop (𝓝 (fun i j=>left i*gaugedKernel c b d e i j*right j)) ∧
      (∀ i,∑ j,left i*gaugedKernel c b d e i j*right j=C*c i) ∧
      (∀ j,∑ i,left i*gaugedKernel c b d e i j*right j=C*c j) :=by
  have h:=weighted_gauged_original_limit hc hcs hb hC hd he hv
  have hS : 0<1+b:=by linarith
  have hout : (fun i j=>(C*c i/((1+b)*d i))*gaugedKernel c b d e i j*(1/e j))=limitMatrix c b C :=by
    funext i j
    unfold gaugedKernel limitMatrix
    field_simp [ne_of_gt (hd i),ne_of_gt (he j),ne_of_gt hS]
    <;> ring
  refine ⟨fun i=>C*c i/((1+b)*d i),fun j=>1/e j,
    fun i=>div_pos (mul_pos hC (hc i)) (mul_pos hS (hd i)),fun j=>one_div_pos.2 (he j),?_,?_,?_⟩
  · simpa only [hout] using h.1
  · intro i
    calc
      _ = ∑ j,limitMatrix c b C i j :=Finset.sum_congr rfl fun j _=>congrFun (congrFun hout i) j
      _ = _ :=h.2.1 i
  · intro j
    calc
      _ = ∑ i,limitMatrix c b C i j :=Finset.sum_congr rfl fun i _=>congrFun (congrFun hout i) j
      _ = _ :=h.2.2 j

#print axioms gauged_response
#print axioms gauged_history_profile_converges
#print axioms weighted_gauged_original_limit
#print axioms weighted_gauged_original_converges
end
end BDRS.WeightedDiagonalDominant
