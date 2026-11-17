import AnchoredLogDynamics
import Mathlib.Analysis.Normed.Module.FiniteDimension

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.MarginalOverlap Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def absorbingRadius (a b g d : ℝ) : ℝ := Real.log ((d*b)/(g*a))

lemma absorbingRadius_nonneg {a b g d : ℝ} (ha : 0<a) (hb : 0<b)
    (hg : 0<g) (hab : a≤b) (hgd : g≤d) : 0≤absorbingRadius a b g d := by
  apply Real.log_nonneg
  apply (le_div_iff₀ (mul_pos hg ha)).2
  calc
    1*(g*a)=g*a := by ring
    _ ≤ g*b := mul_le_mul_of_nonneg_left hab hg.le
    _ ≤ d*b := mul_le_mul_of_nonneg_right hgd hb.le

lemma colDen_bounds_from_entry_box {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    {a b : ℝ} (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hz : ∀ j,0<z j)
    (hlo : ∀ i j,a≤K i j) (hhi : ∀ i j,K i j≤b) :
    ∃ W : ℝ,0<W ∧ ∀ j,a*W≤colDen K r z j ∧ colDen K r z j≤b*W := by
  let w : I → ℝ := fun i => r i/rowDen K z i
  have hw : ∀ i,0<w i := fun i => div_pos (hr i) (rowDen_pos hK hz i)
  refine ⟨∑ i,w i,Finset.sum_pos (fun i _ => hw i) Finset.univ_nonempty,?_⟩
  intro j
  constructor
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right (hlo i j) (hw i).le)
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right (hhi i j) (hw i).le)

/-- Every actual anchored log output lies in the SAME fixed box under entry/target
interval bounds. The row masses need only be positive; no trajectory bound is used. -/
theorem normalized_log_output_bound {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b g d : ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (ha : 0<a) (hb : 0<b) (hg : 0<g) (hd : 0<d)
    (hKlo : ∀ i j,a≤K i j) (hKhi : ∀ i j,K i j≤b)
    (hclo : ∀ j,g≤c j) (hchi : ∀ j,c j≤d) (x : J → ℝ) (j : J) :
    |normalizedLogMap K r c j0 x j|≤absorbingRadius a b g d := by
  let z : J → ℝ := fun j => Real.exp (x j)
  have hz : ∀ j,0<z j := fun j => Real.exp_pos _
  obtain ⟨W,hW,hbounds⟩ := colDen_bounds_from_entry_box hK hr hz hKlo hKhi
  let L : ℝ := g/(b*W)
  let U : ℝ := d/(a*W)
  have hL : 0<L := div_pos hg (mul_pos hb hW)
  have hU : 0<U := div_pos hd (mul_pos ha hW)
  have hS : ∀ j,0<sinkhorn K r c z j := fun j => div_pos (hc j) (colDen_pos hK hr hz j)
  have hlow : ∀ j,L≤sinkhorn K r c z j := by
    intro j
    calc
      L=g/(b*W) := rfl
      _ ≤ c j/(b*W) := (div_le_div_iff_of_pos_right (mul_pos hb hW)).2 (hclo j)
      _ ≤ c j/colDen K r z j := div_le_div_of_nonneg_left (hc j).le
        (colDen_pos hK hr hz j) (hbounds j).2
      _ = sinkhorn K r c z j := rfl
  have hhigh : ∀ j,sinkhorn K r c z j≤U := by
    intro j
    calc
      sinkhorn K r c z j=c j/colDen K r z j := rfl
      _ ≤ d/colDen K r z j := (div_le_div_iff_of_pos_right
        (colDen_pos hK hr hz j)).2 (hchi j)
      _ ≤ d/(a*W) := div_le_div_of_nonneg_left hd.le (mul_pos ha hW) (hbounds j).1
      _ = U := rfl
  have hR : Real.log U-Real.log L=absorbingRadius a b g d := by
    rw [←Real.log_div (ne_of_gt hU) (ne_of_gt hL)]
    unfold absorbingRadius
    apply congrArg Real.log
    dsimp [L,U]
    field_simp [ne_of_gt ha,ne_of_gt hb,ne_of_gt hg,ne_of_gt hW]
  have hl1 := (Real.log_le_log_iff hL (hS j)).2 (hlow j)
  have hu1 := (Real.log_le_log_iff (hS j) hU).2 (hhigh j)
  have hl0 := (Real.log_le_log_iff hL (hS j0)).2 (hlow j0)
  have hu0 := (Real.log_le_log_iff (hS j0) hU).2 (hhigh j0)
  unfold normalizedLogMap
  rw [logMap_eq_log_sinkhorn hK hr hc,logMap_eq_log_sinkhorn hK hr hc]
  change |Real.log (sinkhorn K r c z j)-Real.log (sinkhorn K r c z j0)|≤_
  exact abs_le.2 ⟨by linarith,by linarith⟩

theorem logColumnMap_norm_bound {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b g d : ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (ha : 0<a) (hb : 0<b) (hg : 0<g) (hd : 0<d) (hab : a≤b) (hgd : g≤d)
    (hKlo : ∀ i j,a≤K i j) (hKhi : ∀ i j,K i j≤b)
    (hclo : ∀ j,g≤c j) (hchi : ∀ j,c j≤d) (x : anchorSpace j0) :
    ‖logColumnMap K r c j0 x‖≤absorbingRadius a b g d := by
  change ‖normalizedLogMap K r c j0 (x:J → ℝ)‖≤_
  apply (pi_norm_le_iff_of_nonneg (absorbingRadius_nonneg ha hb hg hab hgd)).2
  intro j
  exact normalized_log_output_bound j0 hK hr hc ha hb hg hd hKlo hKhi hclo hchi x j

/-- A fixed compact convex ball in the actual anchored pair space is invariant and
absorbs every initial pair after TWO steps, uniformly over the stated parameter box. -/
theorem common_compact_absorber {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b g d : ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (ha : 0<a) (hb : 0<b) (hg : 0<g) (hd : 0<d) (hab : a≤b) (hgd : g≤d)
    (hKlo : ∀ i j,a≤K i j) (hKhi : ∀ i j,K i j≤b)
    (hclo : ∀ j,g≤c j) (hchi : ∀ j,c j≤d) :
    let B := Metric.closedBall (0 : anchorSpace j0 × anchorSpace j0) (absorbingRadius a b g d)
    IsCompact B ∧ Convex ℝ B ∧ B.Nonempty ∧
      MapsTo (logPairMap K r c j0) B B ∧
      (∀ p,(logPairMap K r c j0)^[2] p∈B) := by
  dsimp only
  let R := absorbingRadius a b g d
  have hR : 0≤R := absorbingRadius_nonneg ha hb hg hab hgd
  have hbound : ∀ x : anchorSpace j0,‖logColumnMap K r c j0 x‖≤R :=
    logColumnMap_norm_bound j0 hK hr hc ha hb hg hd hab hgd hKlo hKhi hclo hchi
  refine ⟨isCompact_closedBall _ _,convex_closedBall _ _,⟨0,by simpa using hR⟩,?_,?_⟩
  · intro p hp
    rw [Metric.mem_closedBall,dist_eq_norm,sub_zero,Prod.norm_def] at hp ⊢
    change max ‖logColumnMap K r c j0 ((2:ℝ) • p.1-p.2)‖ ‖p.1‖≤R
    exact max_le (hbound _) ((le_max_left _ _).trans hp)
  · intro p
    rw [Metric.mem_closedBall,dist_eq_norm,sub_zero]
    change ‖logPairMap K r c j0 (logPairMap K r c j0 p)‖≤R
    rw [Prod.norm_def]
    exact max_le (hbound _) (hbound _)

#print axioms normalized_log_output_bound
#print axioms common_compact_absorber
end
end BDRS.RankTwoNeighborhood
