import PairedClients

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 750000

/-- Positive diagonal gauges and one simultaneous permutation of the literal
paired matrix. The actual cumulative seeds are transformed, never reset. -/
def gaugedPairedKernel (a e : ℝ) (σ : Equiv.Perm Col) (d f : Col → ℝ)
    (i j : Col) : ℝ:=d i*pairedKernel a e (σ i) (σ j)*f j
def gaugedPairedInput (σ : Equiv.Perm Col) (f z : Col → ℝ) (j : Col) : ℝ:=
  f (σ.symm j)*z (σ.symm j)
def gaugedPairedProfile (a e : ℝ) (σ : Equiv.Perm Col) (f : Col → ℝ)
    (j : Col) : ℝ:=pairedProfile a e (σ j)/f j

lemma gaugedPairedKernel_pos {a e : ℝ} (σ : Equiv.Perm Col) {d f : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hd : ∀ i,0<d i) (hf : ∀ j,0<f j) :
    ∀ i j,0<gaugedPairedKernel a e σ d f i j :=
  fun i j=>mul_pos (mul_pos (hd i) (pairedKernel_pos ha he (σ i) (σ j))) (hf j)

lemma gaugedPairedInput_pos (σ : Equiv.Perm Col) {f z : Col → ℝ}
    (hf : ∀ j,0<f j) (hz : ∀ j,0<z j) : ∀ j,0<gaugedPairedInput σ f z j :=
  fun j=>mul_pos (hf (σ.symm j)) (hz (σ.symm j))

lemma gaugedPaired_rowDen (a e : ℝ) (σ : Equiv.Perm Col) (d f z : Col → ℝ)
    (i : Col) : rowDen (gaugedPairedKernel a e σ d f) z i=
      d i*rowDen (pairedKernel a e) (gaugedPairedInput σ f z) (σ i) := by
  change (∑ j,d i*pairedKernel a e (σ i) (σ j)*f j*z j)=_
  calc
    _ =d i*(∑ j,pairedKernel a e (σ i) (σ j)*(f j*z j)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ =_ := by
      congr 1
      simpa only [rowDen,gaugedPairedInput,Equiv.symm_apply_apply] using
        Equiv.sum_comp σ (fun j=>pairedKernel a e (σ i) j*
          (f (σ.symm j)*z (σ.symm j)))

lemma gaugedPaired_colDen {a e C : ℝ} (σ : Equiv.Perm Col) {d f z : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hd : ∀ i,0<d i) (hf : ∀ j,0<f j)
    (hz : ∀ j,0<z j) (j : Col) :
    colDen (gaugedPairedKernel a e σ d f) (uniformTargets C) z j=
      f j*colDen (pairedKernel a e) (uniformTargets C) (gaugedPairedInput σ f z) (σ j) := by
  change (∑ i,gaugedPairedKernel a e σ d f i j*
    (uniformTargets C i/rowDen (gaugedPairedKernel a e σ d f) z i))=_
  calc
    _ =∑ i,f j*(pairedKernel a e (σ i) (σ j)*
        (uniformTargets C (σ i)/rowDen (pairedKernel a e) (gaugedPairedInput σ f z) (σ i))) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [gaugedPaired_rowDen]
      unfold gaugedPairedKernel uniformTargets
      field_simp [ne_of_gt (hd i),ne_of_gt (rowDen_pos (pairedKernel_pos ha he)
        (gaugedPairedInput_pos σ hf hz) (σ i))]
    _ =f j*(∑ i,pairedKernel a e (σ i) (σ j)*
        (uniformTargets C (σ i)/rowDen (pairedKernel a e) (gaugedPairedInput σ f z) (σ i))) := by
      rw [Finset.mul_sum]
    _ =_ := by
      congr 1
      exact Equiv.sum_comp σ (fun i=>pairedKernel a e i (σ j)*
        (uniformTargets C i/rowDen (pairedKernel a e) (gaugedPairedInput σ f z) i))

lemma gaugedPaired_response {a e C : ℝ} (σ : Equiv.Perm Col) {d f z : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C) (hd : ∀ i,0<d i) (hf : ∀ j,0<f j)
    (hz : ∀ j,0<z j) (j : Col) :
    sinkhorn (gaugedPairedKernel a e σ d f) (uniformTargets C) (uniformTargets C) z j=
      sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C)
        (gaugedPairedInput σ f z) (σ j)/f j := by
  unfold sinkhorn
  rw [gaugedPaired_colDen σ ha he hd hf hz]
  unfold uniformTargets
  field_simp [ne_of_gt (hf j),ne_of_gt (colDen_pos (pairedKernel_pos ha he)
    (uniformTargets_pos hC) (gaugedPairedInput_pos σ hf hz) (σ j))]

lemma gaugedPaired_extrap (σ : Equiv.Perm Col) {f : Col → ℝ} {Q : ℕ → Col → ℝ}
    (hf : ∀ j,0<f j) (hQ : ∀ n j,0<Q n j) (n : ℕ) :
    extrap (fun n=>gaugedPairedInput σ f (Q n)) n=
      gaugedPairedInput σ f (extrap Q n) := by
  funext j
  unfold extrap gaugedPairedInput
  field_simp [ne_of_gt (hf (σ.symm j)),ne_of_gt (hQ n (σ.symm j))]

/-- Exact arbitrary-pair pullback; the anchoring coordinate is allowed to move
under the permutation and is divided out only after taking the actual limit. -/
theorem gaugedPaired_history_profile_limit {a e C : ℝ} (σ : Equiv.Perm Col)
    {d f : Col → ℝ} {Q : ℕ → Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C) (hgain : (pairKappa a)^2≤tubeR)
    (hd : ∀ i,0<d i) (hf : ∀ j,0<f j) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn (gaugedPairedKernel a e σ d f)
      (uniformTargets C) (uniformTargets C) (extrap Q n) j=Q (n+2) j) :
    Tendsto (fun n=>normalize (2 : Col) (Q n)) atTop
      (𝓝 (normalize (2 : Col) (gaugedPairedProfile a e σ f))) := by
  let Z : ℕ → Col → ℝ:=fun n=>gaugedPairedInput σ f (Q n)
  have hZ : ∀ n j,0<Z n j:=fun n=>gaugedPairedInput_pos σ hf (hQ n)
  have hZrec : ∀ n j,sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C)
      (extrap Z n) j=Z (n+2) j := by
    intro n j
    change sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C)
      (extrap (fun n=>gaugedPairedInput σ f (Q n)) n) j=_
    rw [gaugedPaired_extrap σ hf hQ]
    have hz : ∀ l,0<extrap Q n l:=fun l=>div_pos
      (sq_pos_of_pos (hQ (n+1) l)) (hQ n l)
    have hh:=gaugedPaired_response σ ha he hC hd hf hz (σ.symm j)
    rw [hrec n (σ.symm j),Equiv.apply_symm_apply] at hh
    have hh':=(eq_div_iff (ne_of_gt (hf (σ.symm j)))).1 hh
    simpa only [Z,gaugedPairedInput,mul_comm] using hh'.symm
  have hlim:=paired_history_profile_limit ha he hC hgain hZ hZrec
  apply tendsto_pi_nhds.2
  intro j
  have ht:=((tendsto_pi_nhds.1 hlim (σ j)).div
    (tendsto_pi_nhds.1 hlim (σ 2))
    (ne_of_gt (normalizedPairedProfile_pos ha he (σ 2)))).const_mul (f 2/f j)
  have heq (n : ℕ) : (f 2/f j)*
      (normalize (2 : Col) (Z n) (σ j)/normalize (2 : Col) (Z n) (σ 2))=
        normalize (2 : Col) (Q n) j := by
    unfold BDRS.ProjectiveReduction.normalize Z gaugedPairedInput
    simp only [Equiv.symm_apply_apply]
    field_simp [ne_of_gt (hf j),ne_of_gt (hf 2),ne_of_gt (hQ n 2),
      ne_of_gt (hf (σ.symm 2)),ne_of_gt (hQ n (σ.symm 2))]
  have htarget : (f 2/f j)*
      (normalizedPairedProfile a e (σ j)/normalizedPairedProfile a e (σ 2))=
        normalize (2 : Col) (gaugedPairedProfile a e σ f) j := by
    unfold normalizedPairedProfile BDRS.ProjectiveReduction.normalize gaugedPairedProfile
    field_simp [ne_of_gt (hf j),ne_of_gt (hf 2),
      ne_of_gt (pairedProfile_pos ha he 2),ne_of_gt (pairedProfile_pos ha he (σ 2))]
  rw [htarget] at ht
  exact ht.congr' (Eventually.of_forall heq)

lemma gaugedPairedProfile_pos {a e : ℝ} (σ : Equiv.Perm Col) {f : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hf : ∀ j,0<f j) : ∀ j,0<gaugedPairedProfile a e σ f j :=
  fun j=>div_pos (pairedProfile_pos ha he (σ j)) (hf j)

lemma gaugedPairedInput_profile {a e : ℝ} (σ : Equiv.Perm Col) {f : Col → ℝ}
    (hf : ∀ j,0<f j) :
    gaugedPairedInput σ f (gaugedPairedProfile a e σ f)=pairedProfile a e := by
  funext j
  simp only [gaugedPairedInput,gaugedPairedProfile,Equiv.apply_symm_apply]
  exact mul_div_cancel₀ _ (ne_of_gt (hf (σ.symm j)))

lemma gaugedPaired_output_profile {a e C : ℝ} (σ : Equiv.Perm Col) {d f : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C) (hd : ∀ i,0<d i) (hf : ∀ j,0<f j) :
    scaledOutput (gaugedPairedKernel a e σ d f) (uniformTargets C) (uniformTargets C)
      (gaugedPairedProfile a e σ f)=fun i j=>pairedLimit a e C (σ i) (σ j) := by
  have hp:=gaugedPairedProfile_pos σ ha he hf
  funext i j
  unfold scaledOutput
  rw [gaugedPaired_response σ ha he hC hd hf hp,gaugedPaired_rowDen,
    gaugedPairedInput_profile σ hf,paired_profile_fixed ha he hC,
    paired_profile_rowDen ha he]
  unfold gaugedPairedKernel uniformTargets pairedLimit
  field_simp [ne_of_gt (hd i),ne_of_gt (hf j),ne_of_gt (pairedScale_pos ha he),
    ne_of_gt (pairedProfile_pos ha he (σ i))]

/-- Literal SAME original gauged/permuted matrix and auxiliary, with no seed
reset and with BOTH original individual target margins. -/
theorem gaugedPaired_original_limit {a e C : ℝ} (σ : Equiv.Perm Col)
    {d f v : Col → ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (|a-1|/(a+1))^2≤(11/16 : ℝ))
    (hd : ∀ i,0<d i) (hf : ∀ j,0<f j) (hv : ∀ j,0<v j) :
    Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
      (gaugedPairedKernel a e σ d f,v)).1) atTop
        (𝓝 (fun i j=>pairedLimit a e C (σ i) (σ j))) ∧
      (∀ i,∑ j,pairedLimit a e C (σ i) (σ j)=C/3) ∧
      (∀ j,∑ i,pairedLimit a e C (σ i) (σ j)=C/3) := by
  have hK:=gaugedPairedKernel_pos σ ha he hd hf
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence hK
    (uniformTargets_pos hC) (uniformTargets_pos hC) hv
  have hg : (pairKappa a)^2≤tubeR:=by simpa only [pairKappa,tubeR] using hgain
  have hl:=gaugedPaired_history_profile_limit σ ha he hC hg hd hf hQ hrec
  have hp:=gaugedPairedProfile_pos σ ha he hf
  have hu : ∀ j,0<normalize (2 : Col) (gaugedPairedProfile a e σ f) j:=
    fun j=>div_pos (hp j) (hp 2)
  obtain ⟨_,ht,hr,hc⟩:=R1_original (2 : Col) hK (uniformTargets_pos hC)
    (uniformTargets_pos hC) rfl hQ hu hl hrec
  have hout : scaledOutput (gaugedPairedKernel a e σ d f) (uniformTargets C)
      (uniformTargets C) (normalize (2 : Col) (gaugedPairedProfile a e σ f))=
        fun i j=>pairedLimit a e C (σ i) (σ j) := by
    have hnorm : normalize (2 : Col) (gaugedPairedProfile a e σ f)=
        fun j=>(gaugedPairedProfile a e σ f 2)⁻¹*gaugedPairedProfile a e σ f j := by
      funext j
      simp only [BDRS.ProjectiveReduction.normalize,div_eq_mul_inv,mul_comm]
    rw [hnorm,output_homogeneous (inv_ne_zero (ne_of_gt (hp 2)))
      (fun i=>ne_of_gt (rowDen_pos hK hp i))
      (fun j=>ne_of_gt (colDen_pos hK (uniformTargets_pos hC) hp j))]
    exact gaugedPaired_output_profile σ ha he hC hd hf
  rw [hout,hseed] at ht
  rw [hout] at hr hc
  exact ⟨ht,hr,hc⟩

theorem gaugedPaired_original_positive_scaling_limit {a e C : ℝ} (σ : Equiv.Perm Col)
    {d f v : Col → ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (|a-1|/(a+1))^2≤(11/16 : ℝ))
    (hd : ∀ i,0<d i) (hf : ∀ j,0<f j) (hv : ∀ j,0<v j) :
    ∃ left right : Col → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
        (gaugedPairedKernel a e σ d f,v)).1) atTop
        (𝓝 (fun i j=>left i*gaugedPairedKernel a e σ d f i j*right j)) ∧
      (∀ i,∑ j,left i*gaugedPairedKernel a e σ d f i j*right j=C/3) ∧
      (∀ j,∑ i,left i*gaugedPairedKernel a e σ d f i j*right j=C/3) := by
  let left : Col → ℝ:=fun i=>C*pairedProfile a e (σ i)/(3*pairedScale a e*d i)
  let right : Col → ℝ:=fun j=>pairedProfile a e (σ j)/f j
  have hout : (fun i j=>left i*gaugedPairedKernel a e σ d f i j*right j)=
      fun i j=>pairedLimit a e C (σ i) (σ j) := by
    funext i j
    unfold left right gaugedPairedKernel pairedLimit
    field_simp [ne_of_gt (hd i),ne_of_gt (hf j),ne_of_gt (pairedScale_pos ha he)]
  obtain ⟨ht,hr,hc⟩:=gaugedPaired_original_limit σ ha he hC hgain hd hf hv
  refine ⟨left,right,?_,?_,?_,?_,?_⟩
  · intro i
    exact div_pos (mul_pos hC (pairedProfile_pos ha he (σ i)))
      (mul_pos (mul_pos (by norm_num) (pairedScale_pos ha he)) (hd i))
  · exact fun j=>div_pos (pairedProfile_pos ha he (σ j)) (hf j)
  · simpa only [hout] using ht
  · intro i
    calc
      _ =∑ j,pairedLimit a e C (σ i) (σ j) :=
        Finset.sum_congr rfl (fun j _=>congrFun (congrFun hout i) j)
      _ =C/3:=hr i
  · intro j
    calc
      _ =∑ i,pairedLimit a e C (σ i) (σ j) :=
        Finset.sum_congr rfl (fun i _=>congrFun (congrFun hout i) j)
      _ =C/3:=hc j

#print axioms gaugedPaired_history_profile_limit
#print axioms gaugedPaired_original_limit
#print axioms gaugedPaired_original_positive_scaling_limit
end
end BDRS.PairedColumnSynchronization
