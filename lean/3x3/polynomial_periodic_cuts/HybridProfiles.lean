import HybridConvergence
import ProjectivePeriod

namespace BDRS.HybridProfiles
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap BDRS.Oscillation
open BDRS.ProjectiveReduction BDRS.ProjectiveCycle BDRS.ColumnOverlap BDRS.HybridOverlap Filter Set
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

theorem positive_recurrence_matrix_converges {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {Q : ℕ → J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (hrate : hybridRate r c spread lower upper g < 1/3) :
    ∃ a : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (seed K Q)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  have horder := lower_le_upper hK hlo hhi
  have hκ : 0 ≤ hybridRate r c spread lower upper g := mul_nonneg
    (factorRate_nonneg hg (overlap_sum_le_one hK hr hs hcross))
    (factorRate_nonneg hg (columnWeight_sum_le_one hc hlopos horder))
  have hboxorder : ∀ j h, imageLo c upper j h ≤ imageHi c lower j h := by
    intro j h
    have hh := Real.log_le_log (hlopos j h) (horder j h)
    dsimp [imageLo,imageHi]
    linarith
  have hclosed : IsClosed (inputBox j0 (imageLo c upper) (imageHi c lower)) :=
    pairBox_closed j0 _ _
  have himage : ∀ x, normalizedLogMap K r c j0 x ∈ pairBox j0 (imageLo c upper) (imageHi c lower) :=
    fun x => normalizedLogMap_image_mem j0 hK hr hc hlopos hhipos hlo hhi
  have hQB := pairBox_subset_inputBox j0 hboxorder
  have hextrap : ∀ x ∈ pairBox j0 (imageLo c upper) (imageHi c lower),
      ∀ y ∈ pairBox j0 (imageLo c upper) (imageHi c lower),
      (fun j => 2*x j-y j) ∈ inputBox j0 (imageLo c upper) (imageHi c lower) :=
    fun x hx y hy => extrap_pairBox_mem_inputBox j0 hx hy
  have hnorm : ∀ x, normalizedLogMap K r c j0 x j0 = 0 := by intro x; simp [normalizedLogMap]
  have hcon := hybrid_normalizedLogMap_contraction j0 hK hr hc hs hcross hlopos hhipos hhi hg hglobal hκ
  obtain ⟨s,hfixed,ht⟩ := normalized_inertial_converges_on j0 hκ hrate hclosed himage hQB hextrap hnorm hcon
    (normalized_log_recurrence j0 hK hr hc hQ hrec)
  let u : J → ℝ := fun j => Real.exp (s j)
  have hu : ∀ j, 0 < u j := fun j => Real.exp_pos _
  have hl : Tendsto (fun n => ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have hj := tendsto_pi_nhds.1 ht j
    have he := Real.continuous_exp.continuousAt.tendsto.comp hj
    change Tendsto (fun n => Q n j/Q n j0) atTop (𝓝 (Real.exp (s j)))
    simpa only [Function.comp_def,logOrbit,Real.exp_log (div_pos (hQ _ j) (hQ _ j0))] using he
  have hresult := R1_original j0 hK hr hc hmass hQ hu hl hrec
  let a : I → ℝ := fun i => r i/rowDen K u i
  have ha : ∀ i, 0 < a i := fun i => div_pos (hr i) (rowDen_pos hK hu i)
  have heq : scaledOutput K r c u = (fun i j => a i*K i j*u j) := by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [a]
    ring
  refine ⟨a,u,ha,hu,?_,?_,?_⟩
  · simpa only [heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

/-- A nonconstant positive projectively periodic profile must avoid the whole hybrid convergence region. -/
theorem periodic_profile_rate_ge_third {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n))
    (hnonconstant : ∃ n m, normalize j0 (x n) ≠ normalize j0 (x m))
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h) :
    1/3 ≤ hybridRate r c spread lower upper g := by
  by_contra hnot
  have hrate : hybridRate r c spread lower upper g < 1/3 := lt_of_not_ge hnot
  have hfail := projective_periodic_realization j0 hK hr hx hlam hrec hp hperiod hnonconstant
  let Q := recurrence K r c (x 0) (x 1)
  have hQ : ∀ n j, 0 < Q n j := recurrence_ray_positive hK hr hx hlam hrec
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j :=
    recurrence_relation K r c _ _
  obtain ⟨a,b,ha,hb,ht,har,hbc⟩ := positive_recurrence_matrix_converges j0 hK hr hc hmass
    hQ hQrec hs hcross hlopos hhipos hlo hhi hg hglobal hrate
  have hseed : seed K Q = seed K x := by simp [seed,Q]
  apply hfail.2.2.2
  refine ⟨fun i j => a i*K i j*b j,?_⟩
  simpa only [hseed] using ht

#print axioms positive_recurrence_matrix_converges
#print axioms periodic_profile_rate_ge_third
end
end BDRS.HybridProfiles
