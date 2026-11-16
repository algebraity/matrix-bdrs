import TwoRowProfileInjectivity

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

theorem scalar_recurrence_profiles {k d c : J → ℝ} {r : Fin 2 → ℝ} {x : ℕ → ℝ}
    (hk : ∀ j, 0<k j) (hd : ∀ j, 0<d j) (hc : ∀ j, 0<c j) (hr : ∀ i, 0<r i)
    (hx : ∀ n, 0<x n)
    (hrec : ∀ n, x (n+2)=scalarMap k c (r 0/r 1) (x (n+1)) (x n)) :
    let Q := recurrence (matrix k d) r c (profile k d c (x 0)) (profile k d c (x 1))
    ∀ n, ∃ a : ℝ, 0<a ∧ ∀ j, Q n j=a*profile k d c (x n) j := by
  dsimp only
  let Q := recurrence (matrix k d) r c (profile k d c (x 0)) (profile k d c (x 1))
  have hK := matrix_pos hk hd
  have hQ : ∀ n j, 0<Q n j := recurrence_positive hK hr hc
    (profile_pos hk hd hc (hx 0)) (profile_pos hk hd hc (hx 1))
  have hQrec : ∀ n j, sinkhorn (matrix k d) r c (extrap Q n) j=Q (n+2) j :=
    recurrence_relation (matrix k d) r c _ _
  change ∀ n, ∃ a : ℝ, 0<a ∧ ∀ j, Q n j=a*profile k d c (x n) j
  apply Nat.twoStepInduction
  · refine ⟨1,by norm_num,?_⟩
    intro j
    simp [Q]
  · refine ⟨1,by norm_num,?_⟩
    intro j
    simp [Q]
  · intro n hn hn1
    obtain ⟨a,ha,hA⟩ := hn
    obtain ⟨b,hb,hB⟩ := hn1
    let z : J → ℝ := fun j => (profile k d c (x (n+1)) j)^2/profile k d c (x n) j
    have hz : ∀ j, 0<z j := fun j => div_pos
      (sq_pos_of_pos (profile_pos hk hd hc (hx (n+1)) j)) (profile_pos hk hd hc (hx n) j)
    have heq : extrap Q n=fun j => (b^2/a)*z j := by
      funext j
      dsimp only [extrap,z]
      rw [hA,hB]
      field_simp [ne_of_gt ha,ne_of_gt (profile_pos hk hd hc (hx n) j)]
      <;> ring
    obtain ⟨t,ht,hT⟩ := sinkhorn_profile_pair hk hd hc hr (hx (n+1)) (hx n)
    refine ⟨(b^2/a)*t,mul_pos (div_pos (sq_pos_of_pos hb) ha) ht,?_⟩
    intro j
    rw [←hQrec,heq,sinkhorn_homogeneous (ne_of_gt (div_pos (sq_pos_of_pos hb) ha))
      (fun i => ne_of_gt (rowDen_pos hK hz i)) (fun j => ne_of_gt (colDen_pos hK hr hz j))]
    rw [hT,←hrec]
    ring

/-- Every nonconstant positive scalar periodic solution yields an explicit valid original BDRS failure. -/
theorem scalar_periodic_cycle_realization {k d c : J → ℝ} {r : Fin 2 → ℝ} {x : ℕ → ℝ} {p : ℕ}
    (hk : ∀ j, 0<k j) (hd : ∀ j, 0<d j) (hc : ∀ j, 0<c j) (hr : ∀ i, 0<r i)
    (hx : ∀ n, 0<x n) (hp : 0<p)
    (hrec : ∀ n, x (n+2)=scalarMap k c (r 0/r 1) (x (n+1)) (x n))
    (hperiod : ∀ n, x (n+p)=x n) (hnonconstant : ∃ n m, x n≠x m)
    (hne : ∃ j l, k j≠k l) :
    let M : Fin 2 → J → ℝ := fun i j => matrix k d i j*profile k d c (x 1) j
    let v : J → ℝ := fun j => profile k d c (x 1) j/profile k d c (x 0) j
    (∀ i j, 0<M i j) ∧ (∀ j, 0<v j) ∧
      ¬ ∃ L : Fin 2 → J → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  dsimp only
  let K := matrix k d
  let Q := recurrence K r c (profile k d c (x 0)) (profile k d c (x 1))
  have hK := matrix_pos hk hd
  have hQ : ∀ n j, 0<Q n j := recurrence_positive hK hr hc
    (profile_pos hk hd hc (hx 0)) (profile_pos hk hd hc (hx 1))
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j=Q (n+2) j := recurrence_relation K r c _ _
  have hprofiles : ∀ n, ∃ a : ℝ, 0<a ∧ ∀ j, Q n j=a*profile k d c (x n) j :=
    scalar_recurrence_profiles hk hd hc hr hx hrec
  let j0 : J := Classical.arbitrary J
  have hnorm : ∀ n, ProjectiveReduction.normalize j0 (Q n)=
      ProjectiveReduction.normalize j0 (profile k d c (x n)) := by
    intro n
    obtain ⟨a,ha,hA⟩ := hprofiles n
    have he : Q n=fun j => a*profile k d c (x n) j := funext hA
    rw [he]
    funext j
    exact normalize_homogeneous (ne_of_gt ha) j0 j
  have hQperiod : ∀ n, ProjectiveReduction.normalize j0 (Q (n+p))=ProjectiveReduction.normalize j0 (Q n) := by
    intro n
    rw [hnorm,hnorm,hperiod]
  have hQnonconstant : ∃ n m, ProjectiveReduction.normalize j0 (Q n)≠ProjectiveReduction.normalize j0 (Q m) := by
    obtain ⟨n,m,hnm⟩ := hnonconstant
    refine ⟨n,m,?_⟩
    intro he
    rw [hnorm,hnorm] at he
    exact hnm (normalized_profile_injective j0 hk hd hc (hx n) (hx m) hne he)
  refine ⟨fun i j => mul_pos (hK i j) (profile_pos hk hd hc (hx 1) j),
    fun j => div_pos (profile_pos hk hd hc (hx 1) j) (profile_pos hk hd hc (hx 0) j),?_⟩
  have h := R2_original j0 hK hr hQ hQrec hp hQperiod hQnonconstant
  simpa only [seed,Q,recurrence_one,recurrence_zero,K] using h

#print axioms scalar_recurrence_profiles
#print axioms scalar_periodic_cycle_realization
end
end BDRS.TwoRow
