import ProjectiveReduction

namespace BDRS.ProjectiveCycle
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

omit [Fintype J] [Nonempty J] in
lemma extrap_pos {x : ℕ → J → ℝ} (hx : ∀ n j, 0 < x n j) (n : ℕ) :
    ∀ j, 0 < extrap x n j :=
  fun j => div_pos (sq_pos_of_pos (hx (n+1) j)) (hx n j)

/-- Positive phase gauges lift a projective recurrence to the exact raw recurrence. -/
theorem recurrence_ray_lift {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) :
    ∀ n, ∃ a : ℝ, 0 < a ∧ ∀ j,
      recurrence K r c (x 0) (x 1) n j = a*x n j := by
  let Q := recurrence K r c (x 0) (x 1)
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j :=
    recurrence_relation K r c _ _
  change ∀ n, ∃ a : ℝ, 0 < a ∧ ∀ j, Q n j = a*x n j
  apply Nat.twoStepInduction
  · refine ⟨1, by norm_num, ?_⟩
    intro j
    simp [Q]
  · refine ⟨1, by norm_num, ?_⟩
    intro j
    simp [Q]
  · intro n hn hn1
    obtain ⟨a, ha, hA⟩ := hn
    obtain ⟨b, hb, hB⟩ := hn1
    have hs : 0 < b^2/a := div_pos (sq_pos_of_pos hb) ha
    have heq : extrap Q n = fun j => (b^2/a)*extrap x n j := by
      funext j
      dsimp only [extrap]
      rw [hA, hB]
      field_simp [ne_of_gt ha, ne_of_gt (hx n j)]
    refine ⟨(b^2/a)*lam n, mul_pos hs (hlam n), ?_⟩
    intro j
    rw [← hQrec, heq, sinkhorn_homogeneous (ne_of_gt hs)
      (fun i => ne_of_gt (rowDen_pos hK (extrap_pos hx n) i))
      (fun j => ne_of_gt (colDen_pos hK hr (extrap_pos hx n) j)), hrec]
    ring

lemma recurrence_ray_positive {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) :
    ∀ n j, 0 < recurrence K r c (x 0) (x 1) n j := by
  intro n j
  obtain ⟨a, ha, hA⟩ := recurrence_ray_lift hK hr hx hlam hrec n
  rw [hA]
  exact mul_pos ha (hx n j)

lemma recurrence_ray_normalize {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) (n : ℕ) :
    normalize j0 (recurrence K r c (x 0) (x 1) n) = normalize j0 (x n) := by
  obtain ⟨a, ha, hA⟩ := recurrence_ray_lift hK hr hx hlam hrec n
  rw [show recurrence K r c (x 0) (x 1) n = fun j => a*x n j from funext hA]
  funext j
  exact normalize_homogeneous (ne_of_gt ha) j0 j

lemma output_of_ray_pair {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x Q : ℕ → J → ℝ} {n : ℕ} {a b : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (ha : 0 < a) (hb : 0 < b)
    (hA : ∀ j, Q n j = a*x n j) (hB : ∀ j, Q (n+1) j = b*x (n+1) j) :
    scaledOutput K r c (extrap Q n) = scaledOutput K r c (extrap x n) := by
  have he : extrap Q n = fun j => (b^2/a)*extrap x n j := by
    funext j
    dsimp only [extrap]
    rw [hA, hB]
    field_simp [ne_of_gt ha, ne_of_gt (hx n j)]
  rw [he]
  exact output_homogeneous (ne_of_gt (div_pos (sq_pos_of_pos hb) ha))
    (fun i => ne_of_gt (rowDen_pos hK (extrap_pos hx n) i))
    (fun j => ne_of_gt (colDen_pos hK hr (extrap_pos hx n) j))

/-- The actual original matrix at every positive time, without a constant-gauge assumption. -/
theorem projective_original_matrix {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) (n : ℕ) :
    ((bdrsStep r c)^[n+1] (seed K x)).1 = scaledOutput K r c (extrap x n) := by
  let Q := recurrence K r c (x 0) (x 1)
  have hQ := recurrence_ray_positive hK hr hx hlam hrec
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j :=
    recurrence_relation K r c _ _
  have hseed : seed K Q = seed K x := by simp [seed, Q]
  rw [← hseed, R3_orbit hK hr hQ hQrec]
  obtain ⟨a, ha, hA⟩ := recurrence_ray_lift hK hr hx hlam hrec n
  obtain ⟨b, hb, hB⟩ := recurrence_ray_lift hK hr hx hlam hrec (n+1)
  exact output_of_ray_pair hK hr hx ha hb hA hB

/-- The exact variable-gauge matrix formula of the original BDRS algorithm. -/
theorem projective_original_entries {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (n : ℕ) (i : I) (j : J) :
    ((bdrsStep r c)^[n+1] (seed K x)).1 i j =
      lam n*r i*K i j*x (n+2) j/rowDen K (extrap x n) i := by
  rw [projective_original_matrix hK hr hx hlam hrec]
  dsimp only [scaledOutput]
  rw [hrec]
  ring

/-- The actual auxiliary vector remains positive; its scalar gauge need not be periodic. -/
theorem projective_original_auxiliary {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) (n : ℕ) :
    ∃ s : ℝ, 0 < s ∧ ∀ j,
      ((bdrsStep r c)^[n+1] (seed K x)).2 j = s*(x (n+2) j/x (n+1) j) := by
  let Q := recurrence K r c (x 0) (x 1)
  have hQ := recurrence_ray_positive hK hr hx hlam hrec
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j :=
    recurrence_relation K r c _ _
  have hseed : seed K Q = seed K x := by simp [seed, Q]
  obtain ⟨a, ha, hA⟩ := recurrence_ray_lift hK hr hx hlam hrec (n+1)
  obtain ⟨b, hb, hB⟩ := recurrence_ray_lift hK hr hx hlam hrec (n+2)
  refine ⟨b/a, div_pos hb ha, ?_⟩
  intro j
  rw [← hseed, R3_orbit hK hr hQ hQrec]
  change Q (n+2) j/Q (n+1) j = _
  dsimp only [Q]
  rw [hA, hB]
  field_simp [ne_of_gt ha, ne_of_gt (hx (n+1) j)]

#print axioms recurrence_ray_lift
#print axioms projective_original_matrix
#print axioms projective_original_entries
#print axioms projective_original_auxiliary
end
end BDRS.ProjectiveCycle
