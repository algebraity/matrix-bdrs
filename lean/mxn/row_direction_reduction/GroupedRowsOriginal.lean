import GroupedRows

namespace BDRS.GroupedRows
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

/-- Proportional row coalescence commutes with every actual original matrix update after its first step. -/
theorem original_matrix_lift {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c v : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hg : Function.Surjective g)
    (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hv : ∀ j, 0<v j) (n : ℕ) :
    ((bdrsStep r c)^[n+1] (groupedMatrix N g a,v)).1=
      lift g r (((bdrsStep (groupMass g r) c)^[n+1] (N,v)).1) := by
  let Q := recurrence N (groupMass g r) c (fun j => 1/v j) (fun _ => 1)
  have hR : ∀ l, 0<groupMass g r l := groupMass_pos hg hr
  have hQ : ∀ n j, 0<Q n j := recurrence_positive hN hR hc
    (fun j => one_div_pos.2 (hv j)) (fun _ => by norm_num)
  have hrecN : ∀ n j, sinkhorn N (groupMass g r) c (extrap Q n) j=Q (n+2) j :=
    recurrence_relation N (groupMass g r) c _ _
  have hrecM : ∀ n j, sinkhorn (groupedMatrix N g a) r c (extrap Q n) j=Q (n+2) j := by
    intro n j
    rw [sinkhorn_grouped (g:=g) (r:=r) (c:=c) (z:=extrap Q n) hN ha
      (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j))]
    exact hrecN n j
  have hseedN : seed N Q=(N,v) := by
    apply Prod.ext
    · funext l j
      simp [seed,Q]
    · funext j
      simp [seed,Q,ne_of_gt (hv j)]
  have hseedM : seed (groupedMatrix N g a) Q=(groupedMatrix N g a,v) := by
    apply Prod.ext
    · funext i j
      simp [seed,Q]
    · funext j
      simp [seed,Q,ne_of_gt (hv j)]
  have hM := congrArg Prod.fst (R3_orbit (groupedMatrix_pos hN ha) hr hQ hrecM n)
  have hY := congrArg Prod.fst (R3_orbit hN hR hQ hrecN n)
  simp only [hseedM,Prod.fst] at hM
  simp only [hseedN,Prod.fst] at hY
  rw [hM,hY]
  exact output_grouped hN ha hg hr (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j))

theorem original_matrix_push {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c v : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hg : Function.Surjective g)
    (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hv : ∀ j, 0<v j) (n : ℕ) :
    push g (((bdrsStep r c)^[n+1] (groupedMatrix N g a,v)).1)=
      ((bdrsStep (groupMass g r) c)^[n+1] (N,v)).1 := by
  rw [original_matrix_lift hN ha hg hr hc hv,push_lift hg hr]

/-- Equality of any two matrix phases is preserved both ways; in particular least tail periods agree. -/
theorem original_tail_equal_iff {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c v : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hg : Function.Surjective g)
    (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hv : ∀ j, 0<v j) (n m : ℕ) :
    ((bdrsStep r c)^[n+1] (groupedMatrix N g a,v)).1=((bdrsStep r c)^[m+1] (groupedMatrix N g a,v)).1 ↔
      ((bdrsStep (groupMass g r) c)^[n+1] (N,v)).1=((bdrsStep (groupMass g r) c)^[m+1] (N,v)).1 := by
  constructor
  · intro h
    have hh := congrArg (push g) h
    simpa only [original_matrix_push hN ha hg hr hc hv] using hh
  · intro h
    rw [original_matrix_lift hN ha hg hr hc hv,original_matrix_lift hN ha hg hr hc hv,h]

/-- The original matrix sequences converge for exactly the same starts under proportional row splitting. -/
theorem original_convergence_iff {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c v : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hg : Function.Surjective g)
    (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hv : ∀ j, 0<v j) :
    (∃ X : I → J → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (groupedMatrix N g a,v)).1) atTop (𝓝 X)) ↔
    (∃ Y : L → J → ℝ, Tendsto (fun n => ((bdrsStep (groupMass g r) c)^[n] (N,v)).1) atTop (𝓝 Y)) := by
  constructor
  · rintro ⟨X,hX⟩
    refine ⟨push g X,(tendsto_add_atTop_iff_nat 1).1 ?_⟩
    have ht := hX.comp (tendsto_add_atTop_nat 1)
    have hpush : Tendsto (fun n => push g (((bdrsStep r c)^[n+1] (groupedMatrix N g a,v)).1)) atTop (𝓝 (push g X)) := by
      apply tendsto_pi_nhds.2
      intro l
      apply tendsto_pi_nhds.2
      intro j
      apply tendsto_finsetSum
      intro i _
      by_cases hi : g i=l
      · simpa [push,hi] using tendsto_pi_nhds.1 (tendsto_pi_nhds.1 ht i) j
      · simp only [if_neg hi]
        exact tendsto_const_nhds
    simpa only [original_matrix_push hN ha hg hr hc hv] using hpush
  · rintro ⟨Y,hY⟩
    refine ⟨lift g r Y,(tendsto_add_atTop_iff_nat 1).1 ?_⟩
    have ht := hY.comp (tendsto_add_atTop_nat 1)
    have hlift : Tendsto (fun n => lift g r (((bdrsStep (groupMass g r) c)^[n+1] (N,v)).1)) atTop (𝓝 (lift g r Y)) := by
      apply tendsto_pi_nhds.2
      intro i
      apply tendsto_pi_nhds.2
      intro j
      exact (tendsto_pi_nhds.1 (tendsto_pi_nhds.1 ht (g i)) j).const_mul (r i/groupMass g r (g i))
    simpa only [original_matrix_lift hN ha hg hr hc hv] using hlift

#print axioms original_matrix_lift
#print axioms original_tail_equal_iff
#print axioms original_convergence_iff
end
end BDRS.GroupedRows
