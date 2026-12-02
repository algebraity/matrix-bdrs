import ComplementAxis
import ComplementProducedSynchronization
import ComplementLocalBasin
import ComplementClusterEntry

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 800000

def compactBall (a : ℝ) : Set (PairState Index 0) :=
  Metric.closedBall 0 (absorbingRadius (1-a) 1 1 1)

lemma actual_compact_absorption {a : ℝ} (ha0 : 0≤a) (ha1 : a<1) :
    IsCompact (compactBall a) ∧ ∀ p : PairState Index 0,
      (logPairMap (kernel a) ones ones 0)^[2] p∈compactBall a := by
  have hs : 0<1-a := by linarith
  have hs1 : 1-a≤1 := by linarith
  have hlo : ∀ i j,1-a≤kernel a i j := by
    intro i j
    by_cases h : i=j <;> simp [kernel,h] <;> linarith
  have hhi : ∀ i j,kernel a i j≤1 := by
    intro i j
    by_cases h : i=j <;> simp [kernel,h] <;> linarith
  obtain ⟨hB,_,_,_,habs⟩ := common_compact_absorber
    (a:=1-a) (b:=1) (g:=1) (d:=1) (0:Index)
    (kernel_pos ha1) ones_pos ones_pos hs (by norm_num) (by norm_num) (by norm_num)
    hs1 (le_refl 1) hlo hhi (fun _ => le_refl 1) (fun _ => le_refl 1)
  exact ⟨hB,habs⟩

lemma actual_pairMap_continuous {a : ℝ} (ha1 : a<1) :
    Continuous (logPairMap (kernel a) ones ones (0:Index)) :=
  continuous_iff_continuousAt.2 (fun p =>
    (logPairMap_hasFDerivAt 0 (kernel_pos ha1) ones_pos ones_pos p).continuousAt)

/-- ALL actual positive initial pairs, with no supplied scalar, label,
work, energy, future-tail, equilibrium or local-entry premise. -/
theorem positive_complement_all_pairs_attracted {a : ℝ} (ha0 : 0<a) (ha1 : a<1)
    (p : PairState Index 0) :
    Tendsto (fun n => (logPairMap (kernel a) ones ones 0)^[n] p) atTop (𝓝 0) := by
  let F : PairState Index 0 → PairState Index 0 := logPairMap (kernel a) ones ones 0
  obtain ⟨hB,habs⟩ := actual_compact_absorption ha0.le ha1
  have htail (n : ℕ) : F^[n+2] p∈compactBall a := by
    simpa only [F,←Function.iterate_add_apply,Nat.add_comm] using habs (F^[n] p)
  have hmem : Tendsto (fun n => F^[n+2] p) atTop (Filter.principal (compactBall a)) :=
    tendsto_principal.2 (Eventually.of_forall htail)
  obtain ⟨x,hxB,hxtail⟩ := hB.exists_mapClusterPt hmem
  have hx : MapClusterPt x atTop (fun n => F^[n] p) :=
    MapClusterPt.of_comp (tendsto_add_atTop_nat 2) hxtail
  obtain ⟨Q,hQ,hrec,hseed⟩ := every_pair_has_positive_history 0 (kernel_pos ha1)
    ones_pos ones_pos p
  obtain ⟨i,j,hij,hgap⟩ := actual_history_some_pair_synchronizes ha0 ha1 hQ hrec
  have hiter (n : ℕ) : F^[n] p=(anchoredLog 0 (Q (n+1)),anchoredLog 0 (Q n)) := by
    rw [←hseed]
    exact logPairMap_iterate_history 0 (kernel_pos ha1) ones_pos ones_pos hQ hrec n
  let curGap : PairState Index 0 → ℝ := fun z => (z.1:Index → ℝ) i-(z.1:Index → ℝ) j
  let prevGap : PairState Index 0 → ℝ := fun z => (z.2:Index → ℝ) i-(z.2:Index → ℝ) j
  have hcoord (h : Index) : Continuous (fun z : anchorSpace (0:Index) => (z:Index → ℝ) h) :=
    (continuous_apply h).comp continuous_subtype_val
  have hcurCont : Continuous curGap :=
    ((hcoord i).comp continuous_fst).sub ((hcoord j).comp continuous_fst)
  have hprevCont : Continuous prevGap :=
    ((hcoord i).comp continuous_snd).sub ((hcoord j).comp continuous_snd)
  have hcurEq (n : ℕ) : curGap (F^[n] p)=logGap (Q (n+1)) i j := by
    rw [hiter]
    exact anchoredLog_difference (hQ (n+1)) i j
  have hprevEq (n : ℕ) : prevGap (F^[n] p)=logGap (Q n) i j := by
    rw [hiter]
    exact anchoredLog_difference (hQ n) i j
  have hcurLimit : Tendsto (fun n => curGap (F^[n] p)) atTop (𝓝 0) :=
    (hgap.comp (tendsto_add_atTop_nat 1)).congr'
      (Eventually.of_forall (fun n => (hcurEq n).symm))
  have hprevLimit : Tendsto (fun n => prevGap (F^[n] p)) atTop (𝓝 0) :=
    hgap.congr' (Eventually.of_forall (fun n => (hprevEq n).symm))
  have hcurzero : curGap x=0 :=
    eq_of_nhds_neBot ((hx.continuousAt_comp hcurCont.continuousAt).clusterPt.mono hcurLimit)
  have hprevzero : prevGap x=0 :=
    eq_of_nhds_neBot ((hx.continuousAt_comp hprevCont.continuousAt).clusterPt.mono hprevLimit)
  have hcur : (x.1:Index → ℝ) i=(x.1:Index → ℝ) j := sub_eq_zero.1 hcurzero
  have hprev : (x.2:Index → ℝ) i=(x.2:Index → ℝ) j := sub_eq_zero.1 hprevzero
  have hxlim := exact_axis_attracted ha0 ha1 x hij hcur hprev
  obtain ⟨U,hU,hzero,hbasin⟩ := actual_open_local_basin ha1
  exact attracted_cluster_implies_attraction (actual_pairMap_continuous ha1)
    hU hzero hbasin hx hxlim

lemma zero_complement_all_pairs_attracted (p : PairState Index 0) :
    Tendsto (fun n => (logPairMap (kernel 0) ones ones 0)^[n] p) atTop (𝓝 0) := by
  let F : PairState Index 0 → PairState Index 0 := logPairMap (kernel 0) ones ones 0
  obtain ⟨_,habs⟩ := actual_compact_absorption (by norm_num : (0:ℝ)≤0) (by norm_num : (0:ℝ)<1)
  have h2 : F^[2] p=0 := by
    have hh := habs p
    simpa [compactBall,absorbingRadius] using hh
  have hfixed : F 0=0 := actual_log_pair_zero (by norm_num : (0:ℝ)<1)
  have hzero : ∀ n,F^[n] (0:PairState Index 0)=0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply',ih,hfixed]
  have htail : ∀ n,F^[n+2] p=0 := by
    intro n
    rw [Function.iterate_add_apply,h2,hzero]
  apply (tendsto_add_atTop_iff_nat 2).1
  exact tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (htail n).symm))

theorem complement_all_pairs_attracted {a : ℝ} (ha0 : 0≤a) (ha1 : a<1)
    (p : PairState Index 0) :
    Tendsto (fun n => (logPairMap (kernel a) ones ones 0)^[n] p) atTop (𝓝 0) := by
  rcases eq_or_lt_of_le ha0 with h|h
  · rw [←h]
    exact zero_complement_all_pairs_attracted p
  · exact positive_complement_all_pairs_attracted h ha1 p

#print axioms positive_complement_all_pairs_attracted
#print axioms complement_all_pairs_attracted
end
end BDRS.SymmetricComplement
