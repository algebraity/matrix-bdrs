import SectorParameters
import ComplementPairStorage
import Mathlib.Analysis.SpecificLimits.Normed

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement BDRS.PosteriorOverlap BDRS.MarginalOverlap
open Set Filter Function
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000
variable {I : Type*} [Fintype I] [Nonempty I]

def stateGaps (p : ThreePair) : ℝ × ℝ :=
  ((p.1 : Col → ℝ) 0-(p.1 : Col → ℝ) 1,
   (p.2 : Col → ℝ) 0-(p.2 : Col → ℝ) 1)

lemma stateGaps_continuous : Continuous stateGaps := by
  have hcoord (j : Col) : Continuous (fun x : anchorSpace (2 : Col)=>(x : Col → ℝ) j) :=
    (continuous_apply j).comp continuous_subtype_val
  exact (((hcoord 0).comp continuous_fst).sub ((hcoord 1).comp continuous_fst)).prodMk
    (((hcoord 0).comp continuous_snd).sub ((hcoord 1).comp continuous_snd))

omit [Nonempty I] in
lemma sector_gain {K : I → Col → ℝ} {r : I → ℝ} {c z : Col → ℝ}
    (hs : GlobalPairSector K r c) (hz : ∀ j,0<z j) :
    ∃ l : ℝ,0≤l ∧ l≤tubeR ∧ pairGap (sinkhorn K r c z)=l*pairGap z := by
  rcases lt_trichotomy (pairGap z) 0 with hd|hd|hd
  · obtain ⟨hlo,hhi⟩ := (hs z hz).2 hd.le
    let l : ℝ := (-pairGap (sinkhorn K r c z))/(-pairGap z)
    have hden : 0< -pairGap z := neg_pos.2 hd
    have hl0 : 0≤l := div_nonneg (neg_nonneg.2 hhi) hden.le
    have hlr : l≤tubeR := (div_le_iff₀ hden).2 (by linarith)
    refine ⟨l,hl0,hlr,?_⟩
    dsimp [l]
    field_simp [ne_of_lt hd]
  · obtain ⟨hlo,hhi⟩ := (hs z hz).1 (by rw [hd])
    rw [hd,mul_zero] at hhi
    refine ⟨0,le_refl 0,tubeR_pos.le,?_⟩
    rw [zero_mul]
    exact le_antisymm hhi hlo
  · obtain ⟨hlo,hhi⟩ := (hs z hz).1 hd.le
    let l : ℝ := pairGap (sinkhorn K r c z)/pairGap z
    have hl0 : 0≤l := div_nonneg hlo hd.le
    have hlr : l≤tubeR := (div_le_iff₀ hd).2 hhi
    refine ⟨l,hl0,hlr,?_⟩
    exact (div_mul_cancel₀ _ (ne_of_gt hd)).symm

lemma logColumnMap_pairGap {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (x : anchorSpace (2 : Col)) :
    (logColumnMap K r c 2 x : Col → ℝ) 0-(logColumnMap K r c 2 x : Col → ℝ) 1=
      pairGap (sinkhorn K r c (fun j=>Real.exp ((x : Col → ℝ) j))) := by
  change (logMap K r c x 0-logMap K r c x 2)-
    (logMap K r c x 1-logMap K r c x 2)=_
  simp_rw [logMap_eq_log_sinkhorn hK hr hc]
  rw [pairGap_log_sub (fun j=>positive_response hK hr hc (fun _=>Real.exp_pos _) j)]
  ring

lemma stateGaps_step {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hs : GlobalPairSector K r c) (p : ThreePair) :
    ∃ l : ℝ,0≤l ∧ l≤tubeR ∧
      stateGaps (logPairMap K r c 2 p)=linearPairStep l (stateGaps p) := by
  let x : anchorSpace (2 : Col):=(2 : ℝ) • p.1-p.2
  let z : Col → ℝ:=fun j=>Real.exp ((x : Col → ℝ) j)
  obtain ⟨l,hl0,hlr,hout⟩:=sector_gain hs (z:=z) (fun _=>Real.exp_pos _)
  have hin : pairGap z=2*(stateGaps p).1-(stateGaps p).2 := by
    rw [pairGap_exp]
    change (2*(p.1 : Col → ℝ) 0-(p.2 : Col → ℝ) 0)-
      (2*(p.1 : Col → ℝ) 1-(p.2 : Col → ℝ) 1)=_
    dsimp [stateGaps]
    ring
  refine ⟨l,hl0,hlr,?_⟩
  apply Prod.ext
  · change (logColumnMap K r c 2 x : Col → ℝ) 0-
      (logColumnMap K r c 2 x : Col → ℝ) 1=2*l*(stateGaps p).1-l*(stateGaps p).2
    rw [logColumnMap_pairGap hK hr hc]
    change pairGap (sinkhorn K r c z)=_
    rw [hout,hin]
    ring
  · rfl

theorem sector_storage_decay {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hs : GlobalPairSector K r c) (p : ThreePair) :
    ∀ n,pairStorage (stateGaps ((logPairMap K r c 2)^[n] p))≤
      tubeRho^n*pairStorage (stateGaps p) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨l,hl0,hlr,hstep⟩:=stateGaps_step hK hr hc hs ((logPairMap K r c 2)^[n] p)
    rw [Function.iterate_succ_apply',hstep]
    calc
      pairStorage (linearPairStep l (stateGaps ((logPairMap K r c 2)^[n] p)))
          ≤tubeRho*pairStorage (stateGaps ((logPairMap K r c 2)^[n] p)) :=
        pairStorage_gain_contract hl0 hlr _
      _ ≤tubeRho*(tubeRho^n*pairStorage (stateGaps p)) :=
        mul_le_mul_of_nonneg_left ih tubeRho_pos.le
      _ =tubeRho^(n+1)*pairStorage (stateGaps p) := by rw [pow_succ]; ring

theorem sector_gaps_tendsto_zero {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hs : GlobalPairSector K r c) (p : ThreePair) :
    Tendsto (fun n=>stateGaps ((logPairMap K r c 2)^[n] p)) atTop (𝓝 (0,0)) := by
  have hstore:=sector_storage_decay hK hr hc hs p
  have hgeo : Tendsto (fun n=>tubeRho^n*pairStorage (stateGaps p)) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one tubeRho_pos.le tubeRho_lt_one).mul_const
      (pairStorage (stateGaps p))
  have habs : Tendsto (fun n=>|(stateGaps ((logPairMap K r c 2)^[n] p)).1|) atTop (𝓝 0) :=
    squeeze_zero (fun _=>abs_nonneg _) (fun n=>
      (pairStorage_fst_abs_le _).trans (hstore n)) hgeo
  have hcur : Tendsto (fun n=>(stateGaps ((logPairMap K r c 2)^[n] p)).1) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa only [Real.norm_eq_abs] using habs
  have hprevshift : Tendsto (fun n=>(stateGaps ((logPairMap K r c 2)^[n+1] p)).2)
      atTop (𝓝 0) := by
    convert hcur using 1
    funext n
    rw [Function.iterate_succ_apply']
    rfl
  exact hcur.prodMk_nhds ((tendsto_add_atTop_iff_nat 1).1 hprevshift)

#print axioms sector_storage_decay
#print axioms sector_gaps_tendsto_zero
end
end BDRS.PairedColumnSynchronization
