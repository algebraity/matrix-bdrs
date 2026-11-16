import CombinedLogPath
import LocalizedOscillation
import ProjectiveReduction

namespace BDRS.ColumnOverlap
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap BDRS.Oscillation BDRS.ProjectiveReduction
open Filter Set
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Combined row/column overlap gives global original-BDRS convergence, even if neither overlap suffices alone. -/
theorem combined_overlap_bdrs_converges {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hrate : combinedRate r c spread lower upper < 1/3) :
    ∃ a : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK hr hc hv
  have horder := lower_le_upper hK hlo hhi
  have hκ : 0 ≤ combinedRate r c spread lower upper := mul_nonneg
    (sub_nonneg.2 (overlap_sum_le_one hK hr hs hcross))
    (sub_nonneg.2 (columnWeight_sum_le_one hc hlopos horder))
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
  have hcon := combined_normalizedLogMap_contraction j0 hK hr hc hs hcross hlopos hhipos hhi hκ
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
  · simpa only [hseed,heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

#print axioms combined_overlap_bdrs_converges
end
end BDRS.ColumnOverlap
