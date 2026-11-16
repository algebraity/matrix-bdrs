import LogPath
import Oscillation
import ProjectiveReduction

namespace BDRS.MarginalOverlap
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.PosteriorOverlap BDRS.Oscillation
open Filter
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def normalizedLogMap (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j0 : J)
    (x : J → ℝ) (j : J) : ℝ := logMap K r c x j-logMap K r c x j0

def logOrbit (Q : ℕ → J → ℝ) (j0 : J) (n : ℕ) (j : J) : ℝ := Real.log (Q n j/Q n j0)

lemma overlap_sum_le_one {K : I → J → ℝ} {r : I → ℝ} {spread : I → I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h) :
    (∑ i, overlapWeight r spread i) ≤ 1 := by
  let z : J → ℝ := fun _ => 1
  have hz : ∀ j, 0 < z j := fun _ => by norm_num [z]
  have hA := rowProb_pos hK hz
  let j0 := Classical.arbitrary J
  have hpost := posterior_lower hr hA hs (rowProb_spread hK hz hcross)
  have hsum : (∑ i, overlapWeight r spread i) ≤ ∑ i, posterior r (rowProb K z) i j0 :=
    Finset.sum_le_sum (fun i _ => hpost i j0)
  rw [posterior_sum hr hA j0] at hsum
  exact hsum

lemma normalizedLogMap_contraction {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h) :
    ∀ x y, osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) ≤
      (1-∑ i, overlapWeight r spread i)*osc (x-y) := by
  intro x y
  have hκ : 0 ≤ 1-∑ i, overlapWeight r spread i := sub_nonneg.2 (overlap_sum_le_one hK hr hs hcross)
  have heq : osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) =
      osc (logMap K r c x-logMap K r c y) := by
    apply osc_congr
    intro j l
    dsimp [normalizedLogMap]
    ring
  rw [heq]
  obtain ⟨jmin,_,hmin⟩ := Finset.exists_min_image Finset.univ (fun j => x j-y j) Finset.univ_nonempty
  obtain ⟨jmax,_,hmax⟩ := Finset.exists_max_image Finset.univ (fun j => x j-y j) Finset.univ_nonempty
  have hv : ∀ j, x jmin-y jmin ≤ x j-y j ∧ x j-y j ≤ x jmax-y jmax :=
    fun j => ⟨hmin j (Finset.mem_univ _),hmax j (Finset.mem_univ _)⟩
  apply osc_le
  intro j l
  have hb := logMap_difference_bound (c := c) hK hr hs hcross hv j l
  have hrange := difference_le_osc (x-y) jmax jmin
  have hscale := mul_le_mul_of_nonneg_left hrange hκ
  dsimp only [Pi.sub_apply] at *
  linarith

lemma logMap_eq_log_sinkhorn {K : I → J → ℝ} {r : I → ℝ} {c x : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (j : J) :
    logMap K r c x j = Real.log (sinkhorn K r c (fun h => Real.exp (x h)) j) := by
  unfold logMap sinkhorn
  rw [Real.log_div (ne_of_gt (hc j)) (ne_of_gt (colDen_pos hK hr (fun _ => Real.exp_pos _) j))]

lemma exp_inertial_log {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Real.exp (2*Real.log a-Real.log b) = a^2/b := by
  have hlog : Real.log (a^2) = 2*Real.log a := by simpa using Real.log_pow a 2
  rw [←hlog,Real.exp_sub,Real.exp_log (pow_pos ha 2),Real.exp_log hb]

lemma normalized_log_recurrence {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) :
    ∀ n, logOrbit Q j0 (n+2) = normalizedLogMap K r c j0
      (fun j => 2*logOrbit Q j0 (n+1) j-logOrbit Q j0 n j) := by
  intro n
  funext j
  let N : ℕ → J → ℝ := fun n j => Q n j/Q n j0
  have hN : ∀ n j, 0 < N n j := fun n j => div_pos (hQ n j) (hQ n j0)
  have hz : ∀ j, 0 < extrap N n j := fun j => div_pos (sq_pos_of_pos (hN (n+1) j)) (hN n j)
  have he : (fun h => Real.exp (2*logOrbit Q j0 (n+1) h-logOrbit Q j0 n h)) = extrap N n := by
    funext h
    exact exp_inertial_log (hN (n+1) h) (hN n h)
  have hn := normalized_recurrence j0 hK hr hQ hrec n j
  have hn' : Q (n+2) j/Q (n+2) j0 = sinkhorn K r c (extrap N n) j/sinkhorn K r c (extrap N n) j0 := hn
  have hlog := congrArg Real.log hn'
  have hSpos : ∀ h, 0 < sinkhorn K r c (extrap N n) h := fun h => div_pos (hc h) (colDen_pos hK hr hz h)
  rw [Real.log_div (ne_of_gt (hSpos j)) (ne_of_gt (hSpos j0))] at hlog
  simp only [logOrbit] at he
  unfold logOrbit normalizedLogMap
  rw [logMap_eq_log_sinkhorn hK hr hc,logMap_eq_log_sinkhorn hK hr hc,he]
  exact hlog

/-- A marginal-weighted overlap above 2/3 gives convergence for every original BDRS initialization. -/
theorem marginal_overlap_bdrs_converges {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    {spread : I → I → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hoverlap : (2/3:ℝ) < ∑ i, overlapWeight r spread i) :
    ∃ a : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK hr hc hv
  let κ := 1-∑ i, overlapWeight r spread i
  have hκ : 0 ≤ κ := sub_nonneg.2 (overlap_sum_le_one hK hr hs hcross)
  have hκ3 : κ < 1/3 := by dsimp [κ]; linarith
  have hnorm : ∀ x, normalizedLogMap K r c j0 x j0 = 0 := by intro x; simp [normalizedLogMap]
  have hcon := normalizedLogMap_contraction (c := c) j0 hK hr hs hcross
  obtain ⟨s,hfixed,ht⟩ := normalized_inertial_converges j0 hκ hκ3 hnorm hcon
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

#print axioms marginal_overlap_bdrs_converges
end
end BDRS.MarginalOverlap
