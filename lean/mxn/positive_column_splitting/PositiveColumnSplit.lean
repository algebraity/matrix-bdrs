import Dynamics

namespace BDRS.PositiveColumnSplit
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J] [Nonempty L] [DecidableEq J]

def fiberMass (g : L → J) (β : L → ℝ) (j : J) : ℝ :=
  ∑ a, if g a=j then β a else 0

def matrixLift (g : L → J) (β : L → ℝ) (X : I → J → ℝ) (i : I) (a : L) : ℝ :=
  β a*X i (g a)

def vectorLift (g : L → J) (v : J → ℝ) (a : L) : ℝ := v (g a)
def marginalLift (g : L → J) (β : L → ℝ) (c : J → ℝ) (a : L) : ℝ := β a*c (g a)
def stateLift (g : L → J) (β : L → ℝ) (s : State I J) : State I L :=
  (matrixLift g β s.1, vectorLift g s.2)
def push (g : L → J) (Y : I → L → ℝ) (i : I) (j : J) : ℝ :=
  ∑ a, if g a=j then Y i a else 0

lemma sum_fibers (g : L → J) (β : L → ℝ) (f : J → ℝ) :
    (∑ j, f j*fiberMass g β j)=∑ a, f (g a)*β a := by
  unfold fiberMass
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  have he : ∀ j, f j*(if g a=j then β a else 0) =
      if j=g a then f (g a)*β a else 0 := by
    intro j
    by_cases h : j=g a
    · subst j; simp
    · simp [h, Ne.symm h]
  simp_rw [he]
  simp

lemma marginal_sum {g : L → J} {β : L → ℝ}
    (hsum : ∀ j, fiberMass g β j=1) (c : J → ℝ) :
    (∑ a, marginalLift g β c a)=∑ j, c j := by
  calc
    _ = ∑ a, c (g a)*β a := by apply Finset.sum_congr rfl; intro a _; unfold marginalLift; ring
    _ = ∑ j, c j*fiberMass g β j := (sum_fibers g β c).symm
    _ = _ := by simp only [hsum, mul_one]

lemma matrixLift_pos {g : L → J} {β : L → ℝ} {X : I → J → ℝ}
    (hβ : ∀ a, 0<β a) (hX : ∀ i j, 0<X i j) : ∀ i a, 0<matrixLift g β X i a :=
  fun i a => mul_pos (hβ a) (hX i (g a))
lemma marginalLift_pos {g : L → J} {β : L → ℝ} {c : J → ℝ}
    (hβ : ∀ a, 0<β a) (hc : ∀ j, 0<c j) : ∀ a, 0<marginalLift g β c a :=
  fun a => mul_pos (hβ a) (hc (g a))

lemma rowDen_lift {g : L → J} {β : L → ℝ}
    (hsum : ∀ j, fiberMass g β j=1) (X : I → J → ℝ) (v : J → ℝ) (i : I) :
    rowDen (matrixLift g β X) (vectorLift g v) i = rowDen X v i := by
  calc
    _ = ∑ a, (X i (g a)*v (g a))*β a := by
      apply Finset.sum_congr rfl; intro a _; unfold matrixLift vectorLift; ring
    _ = ∑ j, (X i j*v j)*fiberMass g β j := (sum_fibers g β (fun j => X i j*v j)).symm
    _ = _ := by simp only [hsum, mul_one, rowDen]

lemma rowUpdate_lift {g : L → J} {β : L → ℝ}
    (hsum : ∀ j, fiberMass g β j=1) (X : I → J → ℝ) (r : I → ℝ) (v : J → ℝ) (i : I) :
    rowUpdate (matrixLift g β X) r (vectorLift g v) i = rowUpdate X r v i := by
  unfold rowUpdate
  rw [rowDen_lift hsum]

lemma colUpdate_lift {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (X : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) (a : L) :
    colUpdate (matrixLift g β X) r (marginalLift g β c) (vectorLift g v) a =
      colUpdate X r c v (g a) := by
  unfold colUpdate
  simp_rw [rowUpdate_lift hsum]
  have he : (∑ i, matrixLift g β X i a*rowUpdate X r v i)=
      β a*(∑ i, X i (g a)*rowUpdate X r v i) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    unfold matrixLift
    ring
  rw [he]
  unfold marginalLift
  exact mul_div_mul_left _ _ (ne_of_gt (hβ a))

lemma matrixUpdate_lift {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (X : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) :
    matrixUpdate (matrixLift g β X) r (marginalLift g β c) (vectorLift g v)=
      matrixLift g β (matrixUpdate X r c v) := by
  funext i a
  unfold matrixUpdate
  rw [rowUpdate_lift hsum, colUpdate_lift hβ hsum]
  unfold matrixLift
  ring

lemma step_lift {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (r : I → ℝ) (c : J → ℝ) (s : State I J) :
    bdrsStep r (marginalLift g β c) (stateLift g β s)=stateLift g β (bdrsStep r c s) := by
  apply Prod.ext
  · exact matrixUpdate_lift hβ hsum _ _ _ _
  · funext a
    exact colUpdate_lift hβ hsum _ _ _ _ a

/-- Exact intertwining of every original matrix AND auxiliary update, including time zero. -/
theorem original_state_lift {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (r : I → ℝ) (c : J → ℝ) (s : State I J) (n : ℕ) :
    (bdrsStep r (marginalLift g β c))^[n] (stateLift g β s)=
      stateLift g β ((bdrsStep r c)^[n] s) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, step_lift hβ hsum, Function.iterate_succ_apply']

theorem original_matrix_lift {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (r : I → ℝ) (c : J → ℝ) (s : State I J) (n : ℕ) :
    ((bdrsStep r (marginalLift g β c))^[n] (stateLift g β s)).1=
      matrixLift g β ((bdrsStep r c)^[n] s).1 := by
  rw [original_state_lift hβ hsum]
  rfl

lemma push_lift {g : L → J} {β : L → ℝ}
    (hsum : ∀ j, fiberMass g β j=1) (X : I → J → ℝ) :
    push g (matrixLift g β X)=X := by
  funext i j
  calc
    _ = (∑ a, if g a=j then β a else 0)*X i j := by
      unfold push
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : g a=j <;> simp [matrixLift, ha]
    _ = _ := by change fiberMass g β j*X i j=X i j; rw [hsum, one_mul]

lemma matrixLift_injective {g : L → J} {β : L → ℝ}
    (hsum : ∀ j, fiberMass g β j=1) : Function.Injective (matrixLift (I := I) g β) := by
  intro X Y he
  have hh := congrArg (push g) he
  simpa only [push_lift hsum] using hh

theorem original_phase_equal_iff {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (r : I → ℝ) (c : J → ℝ) (s : State I J) (n k : ℕ) :
    ((bdrsStep r (marginalLift g β c))^[n] (stateLift g β s)).1=
      ((bdrsStep r (marginalLift g β c))^[k] (stateLift g β s)).1 ↔
    ((bdrsStep r c)^[n] s).1=((bdrsStep r c)^[k] s).1 := by
  rw [original_matrix_lift hβ hsum, original_matrix_lift hβ hsum]
  exact (matrixLift_injective hsum).eq_iff

lemma continuous_lift (g : L → J) (β : L → ℝ) : Continuous (matrixLift (I := I) g β) := by
  unfold matrixLift
  fun_prop
lemma continuous_push (g : L → J) : Continuous (push (I := I) g) := by
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  unfold push
  apply continuous_finsetSum
  intro a _
  split_ifs <;> fun_prop

/-- Column splitting preserves ordinary matrix convergence in both directions. -/
theorem original_convergence_iff {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    (r : I → ℝ) (c : J → ℝ) (s : State I J) :
    (∃ Y, Tendsto (fun n => ((bdrsStep r (marginalLift g β c))^[n] (stateLift g β s)).1) atTop (𝓝 Y)) ↔
    (∃ X, Tendsto (fun n => ((bdrsStep r c)^[n] s).1) atTop (𝓝 X)) := by
  constructor
  · rintro ⟨Y, hY⟩
    refine ⟨push g Y, ?_⟩
    have hh := ((continuous_push (I := I) g).tendsto Y).comp hY
    simpa only [Function.comp_def, original_matrix_lift hβ hsum, push_lift hsum] using hh
  · rintro ⟨X, hX⟩
    refine ⟨matrixLift g β X, ?_⟩
    have hh := ((continuous_lift g β).tendsto X).comp hX
    simpa only [Function.comp_def, original_matrix_lift hβ hsum] using hh

#print axioms original_state_lift
#print axioms original_phase_equal_iff
#print axioms original_convergence_iff
end
end BDRS.PositiveColumnSplit
