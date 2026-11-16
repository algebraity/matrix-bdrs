import TwoRowRealization

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

lemma scalarMap_constant_ratios {k c : J → ℝ} {rho x y a : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hx : 0<x) (hy : 0<y)
    (ha : 0<a) (hconst : ∀ j, k j=a) : scalarMap k c rho x y=rho/a := by
  have hD : denominator k c x y=a*numerator k c x y := by
    unfold denominator numerator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hconst]
    ring
  unfold scalarMap
  rw [hD]
  field_simp [ne_of_gt ha,ne_of_gt (numerator_pos hk hc hx hy)]

theorem nonconstant_scalar_cycle_has_distinct_ratios {k c : J → ℝ} {rho : ℝ} {x : ℕ → ℝ} {p : ℕ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hx : ∀ n, 0<x n) (hp : 0<p)
    (hrec : ∀ n, x (n+2)=scalarMap k c rho (x (n+1)) (x n))
    (hperiod : ∀ n, x (n+p)=x n) (hnonconstant : ∃ n m, x n≠x m) : ∃ j l, k j≠k l := by
  by_contra hne
  let i : J := Classical.arbitrary J
  have hconst : ∀ j, k j=k i := by
    intro j
    by_contra h
    exact hne ⟨j,i,h⟩
  have htail : ∀ n, x (n+2)=rho/k i := by
    intro n
    rw [hrec,scalarMap_constant_ratios hk hc (hx (n+1)) (hx n) (hk i) hconst]
  have hall : ∀ n, x n=rho/k i := by
    intro n
    have hidx : n+p+p-2+2=n+p+p := Nat.sub_add_cancel (by omega)
    calc
      x n=x (n+p+p) := by rw [hperiod,hperiod]
      _ = x (n+p+p-2+2) := by rw [hidx]
      _ = rho/k i := htail _
  obtain ⟨n,m,hnm⟩ := hnonconstant
  exact hnm ((hall n).trans (hall m).symm)

/-- A hypothetical nonconstant positive scalar cycle produces a valid equal-total instance of the original problem. -/
theorem scalar_cycle_implies_original_problem_failure {k c : J → ℝ} {rho : ℝ} {x : ℕ → ℝ} {p : ℕ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho) (hx : ∀ n, 0<x n) (hp : 0<p)
    (hrec : ∀ n, x (n+2)=scalarMap k c rho (x (n+1)) (x n))
    (hperiod : ∀ n, x (n+p)=x n) (hnonconstant : ∃ n m, x n≠x m) :
    ∃ (M : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (v : J → ℝ),
      (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<v j) ∧
      (∑ i, r i=∑ j, c j) ∧ r 0/r 1=rho ∧
      ¬ ∃ L : Fin 2 → J → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  let R : ℝ := ∑ j, c j
  have hR : 0<R := Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty
  let r : Fin 2 → ℝ := ![rho*R/(1+rho),R/(1+rho)]
  have hr : ∀ i, 0<r i := by
    intro i
    fin_cases i <;> dsimp [r] <;> positivity
  have hden : 1+rho≠0 := ne_of_gt (by linarith)
  have hratio : r 0/r 1=rho := by
    dsimp [r]
    field_simp [ne_of_gt hR,hden]
  have hmass : (∑ i, r i)=∑ j, c j := by
    simp [r,Fin.sum_univ_succ]
    change rho*R/(1+rho)+R/(1+rho)=R
    field_simp [hden]
    <;> ring
  have hrec' : ∀ n, x (n+2)=scalarMap k c (r 0/r 1) (x (n+1)) (x n) := by
    simpa only [hratio] using hrec
  have hne := nonconstant_scalar_cycle_has_distinct_ratios hk hc hx hp hrec hperiod hnonconstant
  have h := scalar_periodic_cycle_realization hk (fun _ => by norm_num : ∀ _ : J, (0:ℝ)<1)
    hc hr hx hp hrec' hperiod hnonconstant hne
  refine ⟨fun i j => matrix k (fun _ => 1) i j*profile k (fun _ => 1) c (x 1) j,
    r,fun j => profile k (fun _ => 1) c (x 1) j/profile k (fun _ => 1) c (x 0) j,
    h.1,hr,h.2.1,hmass,hratio,h.2.2⟩

#print axioms scalar_cycle_implies_original_problem_failure
end
end BDRS.TwoRow
