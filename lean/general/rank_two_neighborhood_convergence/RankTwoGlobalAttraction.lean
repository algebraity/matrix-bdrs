import RankTwoAllPairs
import PositiveFixedDirection
import AnchoredLogDynamics

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The ordinary-rank theorem supplies ONE actual balanced direction attracting
EVERY real anchored pair. The arbitrary-pair and common-limit quantifiers are
derived; this is not an original-current-one convergence assumption. -/
theorem rank_two_all_pairs_attracted
    {K : Matrix I J ℝ} {r : I → ℝ} {c : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hrank : K.rank≤2)
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hmass : ∑ i,r i=∑ j,c j) :
    ∃ u : J → ℝ,(∀ j,0<u j) ∧ u j0=1 ∧
      (∀ j,sinkhorn K r c u j=u j) ∧
      logColumnMap K r c j0 (anchoredLog j0 u)=anchoredLog j0 u ∧
      (∀ p : anchorSpace j0 × anchorSpace j0,
        Tendsto (fun n => (logPairMap K r c j0)^[n] p) atTop
          (𝓝 (anchoredLog j0 u,anchoredLog j0 u))) := by
  let Q0 : ℕ → J → ℝ := recurrence K r c (fun _ => 1) (fun _ => 1)
  have hQ0 : ∀ n j,0<Q0 n j := recurrence_positive hK hr hc
    (fun _ => by norm_num) (fun _ => by norm_num)
  have hrec0 : ∀ n j,sinkhorn K r c (extrap Q0 n) j=Q0 (n+2) j :=
    recurrence_relation K r c _ _
  obtain ⟨u,hu,hu0,_,hfix⟩ := positive_rank_two_history_has_profile_limit
    j0 hK hrank hr hc hmass hQ0 hrec0
  refine ⟨u,hu,hu0,hfix,logColumnMap_fixed_of_fixed_column j0 hK hr hc hu hu0 hfix,?_⟩
  intro p
  obtain ⟨Q,hQ,hrec,hinit⟩ := every_pair_has_positive_history j0 hK hr hc p
  obtain ⟨d,hd,hd0,hlim,hfixd⟩ := positive_rank_two_history_has_profile_limit
    j0 hK hrank hr hc hmass hQ hrec
  have hdu : d=u := normalized_fixed_column_unique j0 hK hr hd hu hd0 hu0 hfixd hfix
  rw [hdu] at hlim
  have ht := anchoredLog_tendsto_of_profile_limit j0 hQ hu hu0 hlim
  have ht1 : Tendsto (fun n => anchoredLog j0 (Q (n+1))) atTop
      (𝓝 (anchoredLog j0 u)) := (tendsto_add_atTop_iff_nat 1).2 ht
  have hp := ht1.prodMk_nhds ht
  convert hp using 1
  funext n
  rw [←hinit]
  exact logPairMap_iterate_history j0 hK hr hc hQ hrec n

#print axioms rank_two_all_pairs_attracted
end
end BDRS.RankTwoNeighborhood
