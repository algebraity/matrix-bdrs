import CompactDescent

namespace BDRS.DiagonalTrace
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000

/-- Compact two-step descent derives a fixed point and convergence of the
whole orbit. No stationary point or strict one-step loss is supplied. -/
theorem compact_two_step_converges {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} (hS : IsCompact S) {E : X → ℝ} {F : X → X} {z : ℕ → X}
    (hE : Continuous E) (hF : Continuous F) (hz : ∀ n,z n∈S)
    (hrec : ∀ n,z (n+1)=F (z n))
    (hnonneg : ∀ p∈S,0≤E p) (hdec : ∀ p∈S,E (F p)≤E p)
    (hstrict : ∀ p∈S,F p≠p → E (F (F p))<E p)
    (hunique : ∀ p∈S,∀ q∈S,F p=p → F q=q → p=q) :
    ∃ star∈S,F star=star ∧ Tendsto z atTop (𝓝 star) := by
  have htwo (n : ℕ) : z (n+2)=F (F (z n)) := by
    rw [show n+2=(n+1)+1 by omega,hrec (n+1),hrec n]
  have hanti : Antitone (fun n => E (z n)) := by
    apply antitone_nat_of_succ_le
    intro n
    rw [hrec n]
    exact hdec (z n) (hz n)
  have hbounded : BddBelow (Set.range (fun n => E (z n))) := by
    refine ⟨0,?_⟩
    rintro _ ⟨n,rfl⟩
    exact hnonneg (z n) (hz n)
  have hlim := tendsto_atTop_ciInf hanti hbounded
  have hshift := hlim.comp (tendsto_add_atTop_nat 2)
  let drop : X → ℝ := fun p => E p-E (F (F p))
  have hdrop : Tendsto (fun n => drop (z n)) atTop (𝓝 0) := by
    convert hlim.sub hshift using 1
    · funext n
      change E (z n)-E (F (F (z n)))=E (z n)-E (z (n+2))
      rw [htwo n]
    · simp
  have hdropCont : Continuous drop := hE.sub (hE.comp (hF.comp hF))
  have hzero (p : X) (hc : MapClusterPt p atTop z) : drop p=0 := by
    have hh := hc.continuousAt_comp hdropCont.continuousAt
    exact eq_of_nhds_neBot (hh.clusterPt.mono hdrop)
  have hfixed (p : X) (hp : p∈S) (hc : MapClusterPt p atTop z) : F p=p := by
    have hh := hzero p hc
    by_contra hne
    have hs := hstrict p hp hne
    change E p-E (F (F p))=0 at hh
    linarith
  have hmem : Tendsto z atTop (Filter.principal S) :=
    tendsto_principal.2 (Eventually.of_forall hz)
  obtain ⟨star,hstar,hcluster⟩ := hS.exists_mapClusterPt hmem
  have hstarF := hfixed star hstar hcluster
  refine ⟨star,hstar,hstarF,?_⟩
  apply hS.tendsto_nhds_of_unique_mapClusterPt (Eventually.of_forall hz)
  intro p hp hc
  exact hunique p hp star hstar (hfixed p hp hc) hstarF

#print axioms compact_two_step_converges
end
end BDRS.DiagonalTrace
