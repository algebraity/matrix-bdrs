import GlobalConvergence

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.MarginalOverlap Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- One fixed anchored column space. Its inherited coordinate norm is the maximum
norm; the Euclidean/modal norm used later is related by a fixed linear equivalence. -/
def anchorSpace (j0 : J) : Submodule ℝ (J → ℝ) where
  carrier := {x | x j0=0}
  zero_mem' := rfl
  add_mem' := by intro x y hx hy; change x j0+y j0=0; rw [hx,hy]; ring
  smul_mem' := by intro a x hx; change a*x j0=0; rw [hx]; ring

theorem anchorSpace_closed (j0 : J) : IsClosed (anchorSpace j0 : Set (J → ℝ)) :=
  isClosed_eq (continuous_apply j0) continuous_const

instance anchorSpace_complete (j0 : J) : CompleteSpace (anchorSpace j0) :=
  (anchorSpace_closed j0).isComplete.completeSpace_coe

def anchoredLog (j0 : J) (u : J → ℝ) : anchorSpace j0 :=
  ⟨fun j => Real.log (u j/u j0),by
    change Real.log (u j0/u j0)=0
    by_cases h : u j0=0
    · simp [h]
    · simp [h]⟩

def logColumnMap (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (x : anchorSpace j0) : anchorSpace j0 :=
  ⟨normalizedLogMap K r c j0 x,by
    change BDRS.PosteriorOverlap.logMap K r c x j0-
      BDRS.PosteriorOverlap.logMap K r c x j0=0
    ring⟩

def logPairMap (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (p : anchorSpace j0 × anchorSpace j0) : anchorSpace j0 × anchorSpace j0 :=
  (logColumnMap K r c j0 ((2:ℝ) • p.1-p.2),p.1)

theorem logPairMap_recurrence {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K r c (extrap Q n) j=Q (n+2) j) (n : ℕ) :
    logPairMap K r c j0 (anchoredLog j0 (Q (n+1)),anchoredLog j0 (Q n))=
      (anchoredLog j0 (Q (n+2)),anchoredLog j0 (Q (n+1))) := by
  apply Prod.ext
  · apply Subtype.ext
    change normalizedLogMap K r c j0 (fun j =>
      2*logOrbit Q j0 (n+1) j-logOrbit Q j0 n j)=logOrbit Q j0 (n+2)
    exact (normalized_log_recurrence j0 hK hr hc hQ hrec n).symm
  · rfl

theorem logPairMap_iterate_history {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K r c (extrap Q n) j=Q (n+2) j) :
    ∀ n,(logPairMap K r c j0)^[n] (anchoredLog j0 (Q 1),anchoredLog j0 (Q 0))=
      (anchoredLog j0 (Q (n+1)),anchoredLog j0 (Q n)) := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,logPairMap_recurrence j0 hK hr hc hQ hrec]

theorem anchoredLog_tendsto_of_profile_limit {Q : ℕ → J → ℝ} {u : J → ℝ}
    (j0 : J) (hQ : ∀ n j,0<Q n j) (hu : ∀ j,0<u j) (hu0 : u j0=1)
    (hlim : Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u)) :
    Tendsto (fun n => anchoredLog j0 (Q n)) atTop (𝓝 (anchoredLog j0 u)) := by
  apply tendsto_subtype_rng.2
  apply tendsto_pi_nhds.2
  intro j
  have hh := (Real.continuousAt_log (ne_of_gt (hu j))).tendsto.comp
    (tendsto_pi_nhds.1 hlim j)
  simpa only [anchoredLog,BDRS.ProjectiveReduction.normalize,hu0,div_one,Function.comp_def] using hh

theorem logColumnMap_fixed_of_fixed_column {K : I → J → ℝ} {r : I → ℝ} {c u : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hu : ∀ j,0<u j) (hu0 : u j0=1) (hfix : ∀ j,sinkhorn K r c u j=u j) :
    logColumnMap K r c j0 (anchoredLog j0 u)=anchoredLog j0 u := by
  have hexp : (fun j => Real.exp ((anchoredLog j0 u : J → ℝ) j))=u := by
    funext j
    simp only [anchoredLog,hu0,div_one,Real.exp_log (hu j)]
  apply Subtype.ext
  funext j
  change normalizedLogMap K r c j0 (anchoredLog j0 u) j=Real.log (u j/u j0)
  unfold normalizedLogMap
  rw [logMap_eq_log_sinkhorn hK hr hc,logMap_eq_log_sinkhorn hK hr hc,hexp,hfix,hfix,hu0]
  simp

theorem anchoredLog_exp (j0 : J) (x : anchorSpace j0) :
    anchoredLog j0 (fun j => Real.exp ((x:J → ℝ) j))=x := by
  apply Subtype.ext
  funext j
  have hx0 : (x:J → ℝ) j0=0 := x.property
  simp only [anchoredLog,hx0,Real.exp_zero,div_one,Real.log_exp]

/-- Every real anchored initial pair is the exact pair of a positive cumulative
history of the SAME K. No original-current-one slice is assumed. -/
theorem every_pair_has_positive_history {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (p : anchorSpace j0 × anchorSpace j0) :
    ∃ Q : ℕ → J → ℝ,(∀ n j,0<Q n j) ∧
      (∀ n j,sinkhorn K r c (extrap Q n) j=Q (n+2) j) ∧
      (anchoredLog j0 (Q 1),anchoredLog j0 (Q 0))=p := by
  let Q := recurrence K r c (fun j => Real.exp ((p.2:J → ℝ) j))
    (fun j => Real.exp ((p.1:J → ℝ) j))
  refine ⟨Q,recurrence_positive hK hr hc (fun _ => Real.exp_pos _) (fun _ => Real.exp_pos _),
    recurrence_relation K r c _ _,?_⟩
  change (anchoredLog j0 (recurrence K r c (fun j => Real.exp ((p.2:J → ℝ) j))
      (fun j => Real.exp ((p.1:J → ℝ) j)) 1),
    anchoredLog j0 (recurrence K r c (fun j => Real.exp ((p.2:J → ℝ) j))
      (fun j => Real.exp ((p.1:J → ℝ) j)) 0))=p
  rw [recurrence_one,recurrence_zero,anchoredLog_exp,anchoredLog_exp]

#print axioms logPairMap_iterate_history
#print axioms anchoredLog_tendsto_of_profile_limit
#print axioms every_pair_has_positive_history
end
end BDRS.RankTwoNeighborhood
