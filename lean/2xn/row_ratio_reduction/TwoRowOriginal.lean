import RowRatio

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

theorem scalar_recurrence_of_column_recurrence {k d c : J → ℝ} {r : Fin 2 → ℝ}
    {Q : ℕ → J → ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j)
    (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn (matrix k d) r c (extrap Q n) j = Q (n+2) j) :
    let x : ℕ → ℝ := fun n => rowRatio (matrix k d) r (extrap Q n)
    (∀ n, 0 < x n) ∧
    (∀ n j, Q (n+2) j = (rowDen (matrix k d) (extrap Q n) 1/r 1)*profile k d c (x n) j) ∧
    (∀ n, x (n+2) = scalarMap k c (r 0/r 1) (x (n+1)) (x n)) := by
  dsimp only
  let x : ℕ → ℝ := fun n => rowRatio (matrix k d) r (extrap Q n)
  let s : ℕ → ℝ := fun n => rowDen (matrix k d) (extrap Q n) 1/r 1
  have hK := matrix_pos hk hd
  have he : ∀ n j, 0 < extrap Q n j :=
    fun n j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  have hx : ∀ n, 0 < x n := fun n => rowRatio_pos hK hr (he n)
  have hs : ∀ n, 0 < s n := fun n => div_pos (rowDen_pos hK (he n) 1) (hr 1)
  have himage : ∀ n j, Q (n+2) j = s n*profile k d c (x n) j := by
    intro n j
    rw [←hrec]
    exact sinkhorn_profile hk hd hr (he n) j
  refine ⟨hx,himage,?_⟩
  intro n
  have heq : extrap Q (n+2) = fun j => ((s (n+1))^2/s n)*
      ((profile k d c (x (n+1)) j)^2/profile k d c (x n) j) := by
    funext j
    dsimp only [extrap]
    have hidx : n+2+1 = n+1+2 := by omega
    rw [hidx,himage,himage]
    field_simp [ne_of_gt (hs n),ne_of_gt (profile_pos hk hd hc (hx n) j)]
    <;> ring
  change rowRatio (matrix k d) r (extrap Q (n+2)) = _
  rw [heq,rowRatio_homogeneous hK hr
    (fun j => div_pos (sq_pos_of_pos (profile_pos hk hd hc (hx (n+1)) j)) (profile_pos hk hd hc (hx n) j))
    (ne_of_gt (div_pos (sq_pos_of_pos (hs (n+1))) (hs n)))]
  exact rowRatio_profile_extrap hk hd hc hr (hx (n+1)) (hx n)

/-- Every positive original two-row BDRS start has this exact scalar recurrence after its image prefix. -/
theorem original_has_two_row_scalar_recurrence {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) :
    ∃ (Q : ℕ → J → ℝ) (x : ℕ → ℝ),
      (∀ n j, 0 < Q n j) ∧ (∀ n, 0 < x n) ∧
      (∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) ∧ seed K Q = (K,v) ∧
      (∀ n j, Q (n+2) j = (rowDen K (extrap Q n) 1/r 1)*
        profile (fun j => K 0 j/K 1 j) (fun j => K 1 j) c (x n) j) ∧
      (∀ n, x (n+2) = scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) (x (n+1)) (x n)) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK hr hc hv
  let k : J → ℝ := fun j => K 0 j/K 1 j
  let d : J → ℝ := fun j => K 1 j
  have hk : ∀ j, 0 < k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hd : ∀ j, 0 < d j := fun j => hK 1 j
  have hrep : K = matrix k d := positive_matrix_representation hK
  have hrec' : ∀ n j, sinkhorn (matrix k d) r c (extrap Q n) j = Q (n+2) j := by
    simpa only [←hrep] using hrec
  have h := scalar_recurrence_of_column_recurrence hk hd hc hr hQ hrec'
  dsimp only at h
  refine ⟨Q,fun n => rowRatio (matrix k d) r (extrap Q n),hQ,h.1,hrec,hseed,?_,h.2.2⟩
  simpa only [←hrep] using h.2.1

#print axioms original_has_two_row_scalar_recurrence
#print axioms scalar_recurrence_of_column_recurrence
end
end BDRS.TwoRow
