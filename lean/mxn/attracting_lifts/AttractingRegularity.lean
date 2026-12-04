import AttractingState

/-!
# Joint regularity of the state map in the data and the state

The data space is `Data I J = (I → J → ℝ) × (I → ℝ) × (J → ℝ) × (J → ℝ)`, holding `(M, r, c, v)`
with the product topology, and `posData` is its open subset of positive data. The state map,
its iterates, and the matrix phase are jointly `C¹` (respectively continuous) on
`posData × LogState J`. The partial derivative of an iterate in the state is continuous in the
data and the state together.
-/

namespace BDRS.Attracting
open BDRS.Cycle BDRS.ProjectiveReduction Filter Set
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Data `(M, r, c, v)`. -/
abbrev Data (I J : Type*) := (I → J → ℝ) × (I → ℝ) × (J → ℝ) × (J → ℝ)

/-- Positive data. -/
def posData : Set (Data I J) :=
  {θ | (∀ i j, 0 < θ.1 i j) ∧ (∀ i, 0 < θ.2.1 i) ∧ (∀ j, 0 < θ.2.2.1 j) ∧ (∀ j, 0 < θ.2.2.2 j)}

/-- The data set `𝒟_{m,n}`: positive data whose marginals each sum to one. -/
def probData : Set (Data I J) :=
  posData ∩ {θ | ∑ i, θ.2.1 i = 1 ∧ ∑ j, θ.2.2.1 j = 1}

omit [Nonempty I] [Nonempty J] in
lemma isOpen_posData : IsOpen (posData : Set (Data I J)) := by
  have h1 : IsOpen {θ : Data I J | ∀ i j, 0 < θ.1 i j} := by
    simp only [setOf_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j =>
      isOpen_lt continuous_const (by fun_prop)
  have h2 : IsOpen {θ : Data I J | ∀ i, 0 < θ.2.1 i} := by
    simp only [setOf_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (by fun_prop)
  have h3 : IsOpen {θ : Data I J | ∀ j, 0 < θ.2.2.1 j} := by
    simp only [setOf_forall]
    exact isOpen_iInter_of_finite fun j => isOpen_lt continuous_const (by fun_prop)
  have h4 : IsOpen {θ : Data I J | ∀ j, 0 < θ.2.2.2 j} := by
    simp only [setOf_forall]
    exact isOpen_iInter_of_finite fun j => isOpen_lt continuous_const (by fun_prop)
  exact h1.inter (h2.inter (h3.inter h4))

/-- The state map of the data `θ`. -/
def dataMap (θ : Data I J) : LogState J → LogState J := stateMap θ.1 θ.2.1 θ.2.2.1

/-- The state map as a function of data and state together. -/
def jointMap (z : Data I J × LogState J) : LogState J := dataMap z.1 z.2

/-- The `n`-th iterate of the state map, as a function of data and state together. -/
def jointIter (n : ℕ) (z : Data I J × LogState J) : LogState J := (dataMap z.1)^[n] z.2

/-- The matrix phase, as a function of data and state together. -/
def jointPhase (z : Data I J × LogState J) : I → J → ℝ := phase z.1.1 z.1.2.1 z.1.2.2.1 z.2

/-- The normalized log state of the run before the first step. -/
def initState (θ : Data I J) : LogState J := (meanZero (fun j => -Real.log (θ.2.2.2 j)), fun _ => 0)

/-- The domain `posData × LogState J` of the joint maps. -/
abbrev domS : Set (Data I J × LogState J) := posData ×ˢ univ

omit [Nonempty I] [Nonempty J] in
lemma isOpen_S : IsOpen (domS : Set (Data I J × LogState J)) := isOpen_posData.prod isOpen_univ

/-! ## Smoothness -/

lemma rowDen_joint (i : I) : ContDiff ℝ 1 (fun z : Data I J × LogState J =>
    rowDen z.1.1 (fun h => Real.exp (2 * z.2.2 h - z.2.1 h)) i) := by
  unfold rowDen; fun_prop

lemma colDen_joint (j : J) : ContDiffOn ℝ 1 (fun z : Data I J × LogState J =>
    colDen z.1.1 z.1.2.1 (fun h => Real.exp (2 * z.2.2 h - z.2.1 h)) j) domS := by
  unfold colDen
  apply ContDiffOn.sum
  intro i _
  apply ContDiffOn.mul (by fun_prop : ContDiff ℝ 1 fun z : Data I J × LogState J => z.1.1 i j).contDiffOn
  exact ContDiffOn.div (by fun_prop : ContDiff ℝ 1 fun z : Data I J × LogState J => z.1.2.1 i).contDiffOn
    (rowDen_joint i).contDiffOn (fun z hz => (rowDen_exp_pos hz.1.1 _ i).ne')

lemma logSinkhorn_joint : ContDiffOn ℝ 1 (fun z : Data I J × LogState J =>
    logSinkhorn z.1.1 z.1.2.1 z.1.2.2.1 (fun j => 2 * z.2.2 j - z.2.1 j)) domS := by
  apply contDiffOn_pi.2
  intro j
  unfold logSinkhorn sinkhorn
  have hd : ContDiffOn ℝ 1 (fun z : Data I J × LogState J =>
      z.1.2.2.1 j / colDen z.1.1 z.1.2.1 (fun h => Real.exp (2 * z.2.2 h - z.2.1 h)) j) domS :=
    ContDiffOn.div (by fun_prop : ContDiff ℝ 1 fun z : Data I J × LogState J => z.1.2.2.1 j).contDiffOn
      (colDen_joint j)
      (fun z hz => (colDen_pos hz.1.1 hz.1.2.1 (fun h => Real.exp_pos _) j).ne')
  exact hd.log (fun z hz =>
    (div_pos (hz.1.2.2.1 j) (colDen_pos hz.1.1 hz.1.2.1 (fun h => Real.exp_pos _) j)).ne')

lemma jointMap_contDiffOn : ContDiffOn ℝ 1 (jointMap : Data I J × LogState J → LogState J) domS := by
  have h2 : ContDiffOn ℝ 1 (fun z : Data I J × LogState J => meanZero z.2.2) domS :=
    ((meanZeroL (J := J)).contDiff.comp (by fun_prop : ContDiff ℝ 1 fun z : Data I J × LogState J => z.2.2)).contDiffOn
  have h3 := (meanZeroL (J := J)).contDiff.comp_contDiffOn (logSinkhorn_joint (I := I) (J := J))
  exact h2.prodMk h3

lemma jointIter_succ (n : ℕ) (z : Data I J × LogState J) :
    jointIter (n + 1) z = jointMap (z.1, jointIter n z) := by
  simp only [jointIter, Function.iterate_succ_apply', jointMap]

lemma jointIter_contDiffOn (n : ℕ) :
    ContDiffOn ℝ 1 (jointIter n : Data I J × LogState J → LogState J) domS := by
  induction n with
  | zero => exact contDiff_snd.contDiffOn
  | succ n ih =>
    have hmap : MapsTo (fun z : Data I J × LogState J => (z.1, jointIter n z)) domS domS :=
      fun z hz => ⟨hz.1, trivial⟩
    exact (jointMap_contDiffOn.comp (contDiffOn_fst.prodMk ih) hmap).congr
      (fun z _ => jointIter_succ n z)

lemma jointIter_continuousOn (n : ℕ) :
    ContinuousOn (jointIter n : Data I J × LogState J → LogState J) domS :=
  (jointIter_contDiffOn n).continuousOn

/-- The partial derivative in the state of the `n`-th iterate. -/
def pderiv (n : ℕ) (θ : Data I J) (s : LogState J) : LogState J →L[ℝ] LogState J :=
  (fderiv ℝ (jointIter n) (θ, s)).comp (ContinuousLinearMap.inr ℝ (Data I J) (LogState J))

lemma iterate_hasFDerivAt (n : ℕ) {θ : Data I J} (hθ : θ ∈ posData) (s : LogState J) :
    HasFDerivAt (dataMap θ)^[n] (pderiv n θ s) s := by
  have hd : DifferentiableAt ℝ (jointIter n) (θ, s) :=
    ((jointIter_contDiffOn n).contDiffAt (isOpen_S.mem_nhds ⟨hθ, trivial⟩)).differentiableAt
      one_ne_zero
  have hin : HasFDerivAt (fun s' : LogState J => (θ, s'))
      (ContinuousLinearMap.inr ℝ (Data I J) (LogState J)) s :=
    (hasFDerivAt_const θ s).prodMk (hasFDerivAt_id s)
  exact hd.hasFDerivAt.comp s hin

lemma pderiv_continuousOn (n : ℕ) :
    ContinuousOn (fun z : Data I J × LogState J => pderiv n z.1 z.2) domS :=
  ((jointIter_contDiffOn n).continuousOn_fderiv_of_isOpen isOpen_S le_rfl).clm_comp
    continuousOn_const

lemma dataMap_differentiable {θ : Data I J} (hθ : θ ∈ posData) :
    Differentiable ℝ (dataMap θ) := fun s => by
  simpa using (iterate_hasFDerivAt 1 hθ s).differentiableAt

lemma iterate_continuous {θ : Data I J} (hθ : θ ∈ posData) (n : ℕ) :
    Continuous (dataMap θ)^[n] :=
  continuous_iff_continuousAt.2 fun s => (iterate_hasFDerivAt n hθ s).continuousAt

/-- Smoothness of the log Sinkhorn map of fixed positive data. -/
lemma logSinkhorn_differentiable {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) :
    Differentiable ℝ (logSinkhorn M r c) := by
  intro y
  let θ : Data I J := (M, r, c, fun _ => 1)
  have hθ : θ ∈ posData := ⟨hM, hr, hc, fun _ => one_pos⟩
  have hd : DifferentiableAt ℝ (fun z : Data I J × LogState J =>
      logSinkhorn z.1.1 z.1.2.1 z.1.2.2.1 (fun j => 2 * z.2.2 j - z.2.1 j)) (θ, (0, fun j => y j / 2)) :=
    (logSinkhorn_joint.contDiffAt (isOpen_S.mem_nhds ⟨hθ, trivial⟩)).differentiableAt one_ne_zero
  have hin : DifferentiableAt ℝ (fun y' : J → ℝ => (θ, ((0 : J → ℝ), fun j => y' j / 2))) y := by
    fun_prop
  have h := hd.comp y hin
  have he : ((fun z : Data I J × LogState J =>
      logSinkhorn z.1.1 z.1.2.1 z.1.2.2.1 (fun j => 2 * z.2.2 j - z.2.1 j)) ∘
      fun y' : J → ℝ => (θ, ((0 : J → ℝ), fun j => y' j / 2))) = logSinkhorn M r c := by
    funext y'
    simp only [Function.comp, θ, Pi.zero_apply, sub_zero]
    congr 1; funext j; ring
  rwa [he] at h

/-! ## Continuity of the phase and of the run -/

lemma jointPhase_continuousOn : ContinuousOn (jointPhase : Data I J × LogState J → I → J → ℝ) domS := by
  apply continuousOn_pi.2; intro i
  apply continuousOn_pi.2; intro j
  unfold jointPhase phase scaledOutput sinkhorn
  have hc := (colDen_joint (I := I) j).continuousOn
  have hr := (rowDen_joint (J := J) i).continuous.continuousOn (s := domS)
  refine ContinuousOn.div (ContinuousOn.mul ?_ (ContinuousOn.div ?_ hc ?_)) hr ?_
  · exact (by fun_prop : Continuous fun z : Data I J × LogState J => z.1.2.1 i * z.1.1 i j).continuousOn
  · exact (by fun_prop : Continuous fun z : Data I J × LogState J => z.1.2.2.1 j).continuousOn
  · exact fun z hz => (colDen_pos hz.1.1 hz.1.2.1 (fun h => Real.exp_pos _) j).ne'
  · exact fun z hz => (rowDen_exp_pos hz.1.1 _ i).ne'

lemma phase_pos {θ : Data I J} (hθ : θ ∈ posData) (s : LogState J) (i : I) (j : J) :
    0 < phase θ.1 θ.2.1 θ.2.2.1 s i j := by
  have hz : ∀ h, 0 < Real.exp (2 * s.2 h - s.1 h) := fun h => Real.exp_pos _
  unfold phase scaledOutput
  exact div_pos (mul_pos (mul_pos (hθ.2.1 i) (hθ.1 i j))
    (sinkhorn_pos' hθ.1 hθ.2.1 hθ.2.2.1 hz j)) (rowDen_pos hθ.1 hz i)

lemma initState_continuousOn : ContinuousOn (initState : Data I J → LogState J) posData := by
  unfold initState
  refine ContinuousOn.prodMk ?_ continuousOn_const
  have hl : ContinuousOn (fun θ : Data I J => fun j => -Real.log (θ.2.2.2 j)) posData := by
    apply continuousOn_pi.2; intro j
    exact ((by fun_prop : Continuous fun θ : Data I J => θ.2.2.2 j).continuousOn.log
      (fun θ hθ => (hθ.2.2.2 j).ne')).neg
  exact (meanZeroL (J := J)).continuous.comp_continuousOn hl

lemma runState_jointIter {θ : Data I J} (hθ : θ ∈ posData) (n : ℕ) :
    runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 n = jointIter n (θ, initState θ) := by
  have h := runState_iterate hθ.1 hθ.2.1 hθ.2.2.1 hθ.2.2.2 0 n
  rw [zero_add] at h
  rw [h, runState_zero hθ.1 hθ.2.1 hθ.2.2.1 hθ.2.2.2]
  rfl

lemma runState_continuousOn (n : ℕ) :
    ContinuousOn (fun θ : Data I J => runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 n) posData := by
  have h : ContinuousOn (fun θ : Data I J => jointIter n (θ, initState θ)) posData :=
    (jointIter_continuousOn n).comp (continuousOn_id.prodMk initState_continuousOn)
      (fun θ hθ => ⟨hθ, trivial⟩)
  exact h.congr (fun θ hθ => runState_jointIter hθ n)

end
end BDRS.Attracting
