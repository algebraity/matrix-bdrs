import GroupedAlgebra

namespace BDRS.GroupedColumns
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.TwoColumn
open Filter
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- All-start convergence for any positive matrix assembled from two nonempty proportional column classes. -/
theorem grouped_bdrs_converges {B : I → Fin 2 → ℝ} {g : J → Fin 2} {a c v : J → ℝ} {r : I → ℝ}
    (hB : ∀ i t, 0 < B i t) (hg : Function.Surjective g) (ha : ∀ j, 0 < a j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j) :
    ∃ p : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < p i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (groupedMatrix B g a,v)).1)
        atTop (𝓝 (fun i j => p i*groupedMatrix B g a i j*b j)) ∧
      (∀ i, ∑ j, p i*groupedMatrix B g a i j*b j = r i) ∧
      (∀ j, ∑ i, p i*groupedMatrix B g a i j*b j = c j) := by
  have hM := groupedMatrix_pos (g := g) hB ha
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hM hr hc hv
  have hz : ∀ n j, 0 < extrap Q n j :=
    fun n j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  have himage : ∀ n, Q (n+2) = lift g a c (push g a (Q (n+2))) := by
    intro n
    have h := sinkhorn_image_lift hB hg ha hr hc (hz n)
    have hEq : sinkhorn (groupedMatrix B g a) r c (extrap Q n) = Q (n+2) := funext (hrec n)
    rwa [hEq] at h
  let R : ℕ → J → ℝ := fun n => Q (n+2)
  let U : ℕ → Fin 2 → ℝ := fun n => push g a (R n)
  have hU : ∀ n t, 0 < U n t := fun n t => push_pos hg ha (hQ (n+2)) t
  have hRimage : R = (fun n => lift g a c (U n)) := by
    funext n
    exact himage n
  have hextrap : ∀ n, extrap Q (n+2) = lift g a c (extrap U n) := by
    intro n
    have hshift : extrap Q (n+2) = extrap R n := by
      funext j
      simp only [extrap,R,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    rw [hshift,hRimage,lift_extrap hg ha hc hU]
  have hUrec : ∀ n t, sinkhorn B r (groupMass g c) (extrap U n) t = U (n+2) t := by
    intro n
    have hraw : sinkhorn (groupedMatrix B g a) r c (extrap Q (n+2)) = Q (n+2+2) := funext (hrec (n+2))
    have hp := push_sinkhorn_grouped hB hg ha hr hc (hz (n+2))
    rw [hraw,hextrap n,push_lift hg ha hc] at hp
    intro t
    have he := congrFun hp t
    simpa [U,R,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using he.symm
  obtain ⟨s,ht⟩ := log_ratio_converges hB hr (groupMass_pos hg hc) hU hUrec
  have hratio : Tendsto (fun n => U n 0/U n 1) atTop (𝓝 (Real.exp s)) := by
    have h := Real.continuous_exp.continuousAt.tendsto.comp ht
    simpa only [Function.comp_def,Real.exp_log (div_pos (hU _ 0) (hU _ 1))] using h
  obtain ⟨j0,hj0⟩ := hg 1
  let u : J → ℝ := fun j => (weight g a c j/weight g a c j0)*
    (if g j=0 then Real.exp s else 1)
  have hu : ∀ j, 0 < u j := by
    intro j
    have hweight := div_pos (weight_pos hg ha hc j) (weight_pos hg ha hc j0)
    dsimp [u]
    split_ifs <;> positivity
  have hnorm_shift : Tendsto (fun n => ProjectiveReduction.normalize j0 (Q (n+2))) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have he : (fun n => Q (n+2) j/Q (n+2) j0) =
        (fun n => (weight g a c j/weight g a c j0)*(U n (g j)/U n 1)) := by
      funext n
      have hEq : Q (n+2) = lift g a c (U n) := himage n
      rw [hEq]
      unfold lift
      rw [hj0]
      field_simp [ne_of_gt (weight_pos hg ha hc j0),ne_of_gt (hU n 1)]
      <;> ring
    change Tendsto (fun n => Q (n+2) j/Q (n+2) j0) atTop (𝓝 (u j))
    rw [he]
    by_cases hj : g j=0
    · simpa [u,hj] using hratio.const_mul (weight g a c j/weight g a c j0)
    · have hj1 : g j=1 := by omega
      have heq : (fun n => (weight g a c j/weight g a c j0)*(U n (g j)/U n 1)) =
          (fun _ : ℕ => weight g a c j/weight g a c j0) := by
        funext n
        rw [hj1,div_self (ne_of_gt (hU n 1)),mul_one]
      rw [heq]
      have huj : u j = weight g a c j/weight g a c j0 := by simp [u,hj]
      rw [huj]
      exact tendsto_const_nhds
  have hnorm : Tendsto (fun n => ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) :=
    (tendsto_add_atTop_iff_nat 2).1 hnorm_shift
  have hresult := R1_original j0 hM hr hc hmass hQ hu hnorm hrec
  let p : I → ℝ := fun i => r i/rowDen (groupedMatrix B g a) u i
  have hp : ∀ i, 0 < p i := fun i => div_pos (hr i) (rowDen_pos hM hu i)
  have heq : scaledOutput (groupedMatrix B g a) r c u =
      (fun i j => p i*groupedMatrix B g a i j*u j) := by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [p]
    ring
  refine ⟨p,u,hp,hu,?_,?_,?_⟩
  · simpa only [hseed,heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

#print axioms grouped_bdrs_converges

end
end BDRS.GroupedColumns
