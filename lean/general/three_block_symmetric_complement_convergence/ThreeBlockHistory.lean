import ThreeBlockResponse

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement
open BDRS.RankTwoNeighborhood Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 500000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

def groupHistory (Q : ℕ → J → ℝ) (n : ℕ) : Index → ℝ := D.push (Q (n+2))

lemma history_produced {Q : ℕ → J → ℝ} (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn D.matrix D.r D.c (extrap Q n) j=Q (n+2) j) (n : ℕ) :
    Q (n+2)=D.lift (D.push (Q (n+2))) := by
  have hh := D.produced_image (z:=extrap Q n)
    (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j))
  have he : sinkhorn D.matrix D.r D.c (extrap Q n)=Q (n+2) := funext (hrec n)
  rw [he] at hh
  exact hh

lemma groupHistory_pos {Q : ℕ → J → ℝ} (hQ : ∀ n j,0<Q n j) :
    ∀ n u,0<D.groupHistory Q n u := fun n => D.push_pos (hQ (n+2))

lemma groupHistory_relation {Q : ℕ → J → ℝ} (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn D.matrix D.r D.c (extrap Q n) j=Q (n+2) j) :
    ∀ n u,sinkhorn (kernel D.a) (targets D.C) (targets D.C)
      (extrap (D.groupHistory Q) n) u=D.groupHistory Q (n+2) u := by
  let U := D.groupHistory Q
  have hU : ∀ n u,0<U n u := D.groupHistory_pos hQ
  have hshape (n : ℕ) : Q (n+2)=D.lift (U n) := D.history_produced hQ hrec n
  intro n u
  have hcur : Q (n+3)=D.lift (U (n+1)) := by
    simpa only [Nat.add_assoc] using hshape (n+1)
  have hprev : Q (n+2)=D.lift (U n) := hshape n
  have hinput : extrap Q (n+2)=D.lift (extrap U n) := by
    calc
      extrap Q (n+2)=extrap (fun m => D.lift (U m)) n := by
        funext j
        change (Q (n+3) j)^2/Q (n+2) j=(D.lift (U (n+1)) j)^2/D.lift (U n) j
        rw [hcur,hprev]
      _ = D.lift (extrap U n) := D.lift_extrap hU n
  have hh := D.push_sinkhorn (z:=extrap Q (n+2))
    (fun j => div_pos (sq_pos_of_pos (hQ ((n+2)+1) j)) (hQ (n+2) j))
  have he : sinkhorn D.matrix D.r D.c (extrap Q (n+2))=Q ((n+2)+2) :=
    funext (hrec (n+2))
  rw [he,hinput,D.push_lift] at hh
  exact congrFun hh.symm u

lemma groupHistory_normalized_tendsto {Q : ℕ → J → ℝ} (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn D.matrix D.r D.c (extrap Q n) j=Q (n+2) j) :
    Tendsto (fun n => BDRS.ProjectiveReduction.normalize (0:Index) (D.groupHistory Q n))
      atTop (𝓝 ones) := by
  let U := D.groupHistory Q
  have hU : ∀ n u,0<U n u := D.groupHistory_pos hQ
  have hrecU := D.groupHistory_relation hQ hrec
  have hp := BDRS.ComplementNeighborhood.complement_uniform_all_pairs_attracted
    D.a_nonneg D.a_lt_one D.C_pos (anchoredLog (0:Index) (U 1),anchoredLog (0:Index) (U 0))
  have hlogs : Tendsto (fun n => anchoredLog (0:Index) (U n)) atTop
      (𝓝 (0:anchorSpace (0:Index))) := by
    have hh := continuous_snd.continuousAt.tendsto.comp hp
    simpa [Function.comp_def,
      logPairMap_iterate_history 0 (kernel_pos D.a_lt_one) (targets_pos D.C_pos)
        (targets_pos D.C_pos) hU hrecU] using hh
  apply tendsto_pi_nhds.2
  intro u
  have heval : Continuous (fun x : anchorSpace (0:Index) => (x:Index → ℝ) u) :=
    (continuous_apply u).comp continuous_subtype_val
  have hh := Real.continuous_exp.continuousAt.tendsto.comp
    (heval.continuousAt.tendsto.comp hlogs)
  simpa only [Function.comp_def,anchoredLog,BDRS.ProjectiveReduction.normalize,
    Real.exp_log (div_pos (hU _ _) (hU _ _)),ZeroMemClass.coe_zero,Pi.zero_apply,
    Real.exp_zero,ones] using hh

/-- The TWO actual outputs Q2,Q3 seed the group theorem. The original
arbitrary Q0,Q1 need not have any within-block produced shape. -/
theorem history_normalized_tendsto {Q : ℕ → J → ℝ} (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn D.matrix D.r D.c (extrap Q n) j=Q (n+2) j) (j0 : J) :
    Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop
      (𝓝 (BDRS.ProjectiveReduction.normalize j0 D.profile)) := by
  let U := D.groupHistory Q
  have hU : ∀ n u,0<U n u := D.groupHistory_pos hQ
  have hgroup := D.groupHistory_normalized_tendsto hQ hrec
  have hraw (j : J) : Tendsto (fun n => Q (n+2) j/U n 0) atTop (𝓝 (D.profile j)) := by
    have hh := (tendsto_pi_nhds.1 hgroup (D.tau j)).const_mul (D.profile j)
    have ht : Tendsto (fun n => D.profile j*(U n (D.tau j)/U n 0)) atTop
        (𝓝 (D.profile j)) := by
      simpa only [BDRS.ProjectiveReduction.normalize,ones,mul_one] using hh
    apply ht.congr' (Eventually.of_forall (fun n => ?_))
    rw [D.history_produced hQ hrec n,D.lift_apply]
    change D.profile j*(U n (D.tau j)/U n 0)=
      (D.profile j*U n (D.tau j))/U n 0
    ring
  apply (tendsto_add_atTop_iff_nat 2).1
  apply tendsto_pi_nhds.2
  intro j
  have hh := (hraw j).div (hraw j0) (ne_of_gt (D.profile_pos j0))
  apply hh.congr' (Eventually.of_forall (fun n => ?_))
  change (Q (n+2) j/U n 0)/(Q (n+2) j0/U n 0)=Q (n+2) j/Q (n+2) j0
  field_simp [ne_of_gt (hU n 0),ne_of_gt (hQ (n+2) j0)]

#print axioms history_produced
#print axioms groupHistory_relation
#print axioms history_normalized_tendsto
end Data
end
end BDRS.ThreeBlockComplement
