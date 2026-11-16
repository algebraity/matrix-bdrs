import ProjectiveLift

namespace BDRS.ProjectiveCycle
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Current-first positive state map, matching the interval checker's coordinate order. -/
def positiveStateStep (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (s : (J → ℝ) × (J → ℝ)) : (J → ℝ) × (J → ℝ) :=
  (normalize j0 (sinkhorn K r c (fun j => (s.1 j)^2/s.2 j)), s.1)

/-- Previous/current profile: x0 is previous, x1 is current. -/
def stateProfile (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (s : (J → ℝ) × (J → ℝ)) (n : ℕ) : J → ℝ :=
  ((positiveStateStep K r c j0)^[n] s).2

def stateCurrent (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (s : (J → ℝ) × (J → ℝ)) (n : ℕ) : J → ℝ :=
  ((positiveStateStep K r c j0)^[n] s).1

@[simp] lemma stateProfile_zero (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) : stateProfile K r c j0 s 0 = s.2 := rfl

@[simp] lemma stateProfile_one (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) : stateProfile K r c j0 s 1 = s.1 := rfl

lemma stateProfile_succ (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) (n : ℕ) :
    stateProfile K r c j0 s (n+1) = stateCurrent K r c j0 s n := by
  unfold stateProfile stateCurrent
  rw [Function.iterate_succ_apply']
  rfl

@[simp] lemma stateProfile_two (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) :
    stateProfile K r c j0 s 2 = (positiveStateStep K r c j0 s).1 := rfl

lemma positiveStateStep_pos {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j) :
    (∀ j, 0 < (positiveStateStep K r c j0 s).1 j) ∧
      (∀ j, 0 < (positiveStateStep K r c j0 s).2 j) := by
  have hz : ∀ j, 0 < (s.1 j)^2/s.2 j :=
    fun j => div_pos (sq_pos_of_pos (hcur j)) (hprev j)
  have hS : ∀ j, 0 < sinkhorn K r c (fun j => (s.1 j)^2/s.2 j) j :=
    fun j => div_pos (hc j) (colDen_pos hK hr hz j)
  exact ⟨fun j => div_pos (hS j) (hS j0), hcur⟩

lemma positiveStateOrbit_pos {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j) :
    ∀ n, (∀ j, 0 < ((positiveStateStep K r c j0)^[n] s).1 j) ∧
      (∀ j, 0 < ((positiveStateStep K r c j0)^[n] s).2 j) := by
  intro n
  induction n with
  | zero => exact ⟨hcur, hprev⟩
  | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact positiveStateStep_pos j0 hK hr hc ih.1 ih.2

lemma stateProfile_pos {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j) :
    ∀ n j, 0 < stateProfile K r c j0 s n j :=
  fun n => (positiveStateOrbit_pos j0 hK hr hc hcur hprev n).2

lemma stateProfile_relation (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) (n : ℕ) :
    stateProfile K r c j0 s (n+2) =
      normalize j0 (sinkhorn K r c (extrap (stateProfile K r c j0 s) n)) := by
  rw [show n+2 = (n+1)+1 by omega, stateProfile_succ]
  unfold stateCurrent
  rw [Function.iterate_succ_apply']
  change normalize j0 (sinkhorn K r c
    (fun j => (((positiveStateStep K r c j0)^[n] s).1 j)^2 /
      ((positiveStateStep K r c j0)^[n] s).2 j)) = _
  rw [show (fun j => (((positiveStateStep K r c j0)^[n] s).1 j)^2 /
      ((positiveStateStep K r c j0)^[n] s).2 j) =
      extrap (stateProfile K r c j0 s) n from by
    rw [extrap_eq, stateProfile_succ]
    rfl]

/-- The coordinate formula used by the direct quotient-rule interval checker. -/
theorem positiveStateStep_coordinate {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j) (j : J) :
    (positiveStateStep K r c j0 s).1 j = (c j/c j0)*
      (colDen K r (fun j => (s.1 j)^2/s.2 j) j0 /
       colDen K r (fun j => (s.1 j)^2/s.2 j) j) := by
  have hz : ∀ j, 0 < (s.1 j)^2/s.2 j :=
    fun j => div_pos (sq_pos_of_pos (hcur j)) (hprev j)
  dsimp only [positiveStateStep, ProjectiveReduction.normalize, sinkhorn]
  field_simp [ne_of_gt (hc j0), ne_of_gt (colDen_pos hK hr hz j0),
    ne_of_gt (colDen_pos hK hr hz j)]

lemma stateProfile_anchor {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) :
    ∀ n, stateProfile K r c j0 s n j0 = 1 := by
  have hx := stateProfile_pos j0 hK hr hc hcur hprev
  apply Nat.twoStepInduction
  · simpa only [stateProfile_zero] using hprev0
  · simpa only [stateProfile_one] using hcur0
  · intro n _ _
    rw [stateProfile_relation]
    exact div_self (ne_of_gt (div_pos (hc j0)
      (colDen_pos hK hr (extrap_pos hx n) j0)))

lemma stateProfile_normalize {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) (n : ℕ) :
    normalize j0 (stateProfile K r c j0 s n) = stateProfile K r c j0 s n := by
  funext j
  simp only [ProjectiveReduction.normalize,
    stateProfile_anchor j0 hK hr hc hcur hprev hcur0 hprev0, div_one]

/-- Every normalized positive state orbit supplies strictly positive projective gauges. -/
theorem stateProfile_projective_recurrence {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j) :
    ∃ lam : ℕ → ℝ, (∀ n, 0 < lam n) ∧ ∀ n j,
      sinkhorn K r c (extrap (stateProfile K r c j0 s) n) j =
        lam n*stateProfile K r c j0 s (n+2) j := by
  let x := stateProfile K r c j0 s
  have hx := stateProfile_pos j0 hK hr hc hcur hprev
  let lam := fun n => sinkhorn K r c (extrap x n) j0
  have hpos : ∀ n, 0 < lam n :=
    fun n => div_pos (hc j0) (colDen_pos hK hr (extrap_pos hx n) j0)
  refine ⟨lam, hpos, ?_⟩
  intro n j
  have hh := congrFun (stateProfile_relation K r c j0 s n) j
  change x (n+2) j = sinkhorn K r c (extrap x n) j/lam n at hh
  have he := (eq_div_iff (ne_of_gt (hpos n))).1 hh
  nlinarith [he]

lemma stateProfile_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s) :
    ∀ n, stateProfile K r c j0 s (n+p) = stateProfile K r c j0 s n := by
  intro n
  unfold stateProfile
  rw [Function.iterate_add_apply, hreturn]

lemma stateCurrent_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s) :
    ∀ n, stateCurrent K r c j0 s (n+p) = stateCurrent K r c j0 s n := by
  intro n
  unfold stateCurrent
  rw [Function.iterate_add_apply, hreturn]

lemma stateProfile_seed (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (j0 : J) (s : (J → ℝ) × (J → ℝ)) :
    seed K (stateProfile K r c j0 s) =
      (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j) := by
  simp only [seed, stateProfile_zero, stateProfile_one]

#print axioms positiveStateStep_coordinate
#print axioms stateProfile_projective_recurrence
#print axioms stateProfile_periodic
end
end BDRS.ProjectiveCycle
