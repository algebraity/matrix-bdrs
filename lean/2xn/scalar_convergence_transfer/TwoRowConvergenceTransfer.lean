import TwoRowOriginal

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Common column-mass normalization leaves the exact scalar dynamics unchanged. -/
lemma scalarMap_mass_scaling (k c : J → ℝ) (rho x y : ℝ) {s : ℝ} (hs : s ≠ 0) :
    scalarMap k (fun j => s*c j) rho x y = scalarMap k c rho x y := by
  have hN : numerator k (fun j => s*c j) x y = s*numerator k c x y := by
    unfold numerator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hD : denominator k (fun j => s*c j) x y = s*denominator k c x y := by
    unfold denominator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold scalarMap
  rw [hN,hD]
  calc
    rho*(s*numerator k c x y)/(s*denominator k c x y) =
        s*(rho*numerator k c x y)/(s*denominator k c x y) := by ring
    _ = _ := mul_div_mul_left _ _ hs

/-- This theorem is CONDITIONAL on the unresolved global scalar convergence premise. -/
theorem original_converges_of_scalar_convergence {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)
    (hscalar : ∀ x : ℕ → ℝ, (∀ n, 0 < x n) →
      (∀ n, x (n+2) = scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) (x (n+1)) (x n)) →
      ∃ s : ℝ, 0 < s ∧ Tendsto x atTop (𝓝 s)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  obtain ⟨Q,x,hQ,hx,hrec,hseed,himage,hxrec⟩ := original_has_two_row_scalar_recurrence hK hr hc hv
  obtain ⟨s,hs,hxs⟩ := hscalar x hx hxrec
  let k : J → ℝ := fun j => K 0 j/K 1 j
  let d : J → ℝ := fun j => K 1 j
  let P : ℝ → J → ℝ := fun z => profile k d c z
  have hk : ∀ j, 0 < k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hd : ∀ j, 0 < d j := fun j => hK 1 j
  have hP : ∀ j, 0 < P s j := profile_pos hk hd hc hs
  have hPt : ∀ j, Tendsto (fun n => P (x n) j) atTop (𝓝 (P s j)) := by
    intro j
    exact tendsto_const_nhds.div (tendsto_const_nhds.mul
      (tendsto_const_nhds.add (tendsto_const_nhds.mul hxs)))
      (ne_of_gt (mul_pos (hd j) (by nlinarith [mul_pos (hk j) hs])))
  let u : J → ℝ := BDRS.ProjectiveReduction.normalize j0 (P s)
  have hu : ∀ j, 0 < u j := fun j => div_pos (hP j) (hP j0)
  have hn : ∀ n, BDRS.ProjectiveReduction.normalize j0 (Q (n+2)) =
      BDRS.ProjectiveReduction.normalize j0 (P (x n)) := by
    intro n
    funext j
    unfold BDRS.ProjectiveReduction.normalize
    rw [himage,himage]
    exact mul_div_mul_left _ _ (ne_of_gt (div_pos
      (rowDen_pos hK (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)) 1) (hr 1)))
  have ht : Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply (tendsto_add_atTop_iff_nat (f:=fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) 2).1
    apply tendsto_pi_nhds.2
    intro j
    have h := (hPt j).div (hPt j0) (ne_of_gt (hP j0))
    have hh : ∀ n, Q (n+2) j/Q (n+2) j0 = P (x n) j/P (x n) j0 :=
      fun n => congrFun (hn n) j
    change Tendsto (fun n => Q (n+2) j/Q (n+2) j0) atTop (𝓝 (P s j/P s j0))
    simp_rw [hh]
    exact h
  have hresult := R1_original j0 hK hr hc hmass hQ hu ht hrec
  let a : Fin 2 → ℝ := fun i => r i/rowDen K u i
  have ha : ∀ i, 0 < a i := fun i => div_pos (hr i) (rowDen_pos hK hu i)
  have heq : scaledOutput K r c u = fun i j => a i*K i j*u j := by
    funext i j
    unfold scaledOutput
    rw [hresult.1]
    dsimp [a]
    ring
  refine ⟨a,u,ha,hu,?_,?_,?_⟩
  · simpa only [hseed,heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

#print axioms scalarMap_mass_scaling
#print axioms original_converges_of_scalar_convergence
end
end BDRS.TwoRow
